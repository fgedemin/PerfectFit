using Microsoft.Toolkit.Mvvm.ComponentModel;
using Microsoft.Toolkit.Mvvm.Input;
using Microsoft.Toolkit.Mvvm.Messaging;
using PerfectFit.UI.Contracts.Services;
using PerfectFit.UI.Messages;
using PerfectFit.UI.Models.Responses.WorkoutPlans;
using PerfectFit.UI.Utility;
using PerfectFit.UI.Views;
using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Linq;
using System.Net;
using System.Text;
using System.Threading.Tasks;
using System.Timers;

namespace PerfectFit.UI.ViewModels.WorkoutPlanVM
{
    public class WorkoutSessionViewModel : ObservableObject
    {
        private int? currentWorkoutSets;
        private int durationWithSets;
        private readonly Timer timer;
        private readonly Stopwatch stopwatch;
        private readonly Models.Requests.WorkoutSession workoutSession;
        private readonly IWorkoutService workoutService;
        private readonly INavigationService navigationService;
        private readonly IDialogService dialogService;
        private Queue<WorkoutRoutine> workoutRoutines;
        private WorkoutRoutine currentWorkoutRoutine;
        private WorkoutPlan workoutPlan;
        private string buttonText;

        private int workoutRoutinePerformedCount;
        private int workoutRoutineCount;
        private double workoutRoutineProgress;
        private bool isInitialized;
        private bool isLoaded;

        public WorkoutRoutine CurrentWorkoutRoutine
        {
            get => currentWorkoutRoutine;
            set => SetProperty(ref currentWorkoutRoutine, value);
        }

        public int WorkoutRoutinePerformedCount
        {
            get => workoutRoutinePerformedCount;
            set => SetProperty(ref workoutRoutinePerformedCount, value);
        }

        public int WorkoutRoutineCount
        {
            get => workoutRoutineCount;
            set => SetProperty(ref workoutRoutineCount, value);
        }

        public double WorkoutRoutineProgress
        {
            get => workoutRoutineProgress;
            set => SetProperty(ref workoutRoutineProgress, value);
        }

        public string ButtonText
        {
            get => buttonText;
            set => SetProperty(ref buttonText, value);
        }

        public bool IsInitialized
        {
            get => isInitialized;
            set => SetProperty(ref isInitialized, value);
        }

        public int? CurrentWorkoutSets
        {
            get => currentWorkoutSets;
            set => SetProperty(ref currentWorkoutSets, value);
        }

        public bool IsLoaded
        {
            get => isLoaded;
            set => SetProperty(ref isLoaded, value);
        }

        public int WorkoutDurationInSeconds => (int)stopwatch.Elapsed.TotalSeconds;

        public IRelayCommand QuitCommand { get; }
        public IRelayCommand NextRoutineCommand { get; }

        public WorkoutSessionViewModel(IWorkoutService workoutService, INavigationService navigationService, IDialogService dialogService)
        {
            stopwatch = new Stopwatch();
            timer = new Timer();
            timer.Interval = 25;
            timer.Elapsed += Timer_Elapsed;
            ButtonText = "Start";
            IsLoaded = false;

            workoutSession = new Models.Requests.WorkoutSession
            {
                Details = new List<Models.Requests.WorkoutSessionDetail>()
            };

            QuitCommand = new AsyncRelayCommand(Quit);
            NextRoutineCommand = new AsyncRelayCommand(NextRoutine);

            WeakReferenceMessenger.Default.Register<WorkoutSessionViewModel, WorkoutPlanMessage, int>(this, 2, (r, v) =>
            {
                r.workoutPlan = v.Value;
                r.workoutRoutines = new Queue<WorkoutRoutine>(v.Value.WorkoutRoutines);
                r.workoutSession.Details.Clear();

                r.timer.Stop();
                r.stopwatch.Reset();
                r.ButtonText = "Start";

                
                r.WorkoutRoutineCount = v.Value.WorkoutRoutines.Count;
                r.WorkoutRoutinePerformedCount = 0;
                r.WorkoutRoutineProgress = 0;
                r.durationWithSets = 0;

                r.CurrentWorkoutSets = null;
                r.CurrentWorkoutRoutine = null;

                r.IsInitialized = false;
                r.IsLoaded = true;
            });
            this.workoutService = workoutService;
            this.navigationService = navigationService;
            this.dialogService = dialogService;
        }

        private void Timer_Elapsed(object sender, ElapsedEventArgs e)
        {
            if ((workoutRoutines.Any() || CurrentWorkoutSets is null || CurrentWorkoutSets > 1) &&
                stopwatch.Elapsed.TotalSeconds >= currentWorkoutRoutine.Duration && ButtonText != "Next")
            {
                ButtonText = "Next";
            }

            NextRoutineCommand.NotifyCanExecuteChanged();
            OnPropertyChanged(nameof(WorkoutDurationInSeconds));
        }

        private async Task NextRoutine()
        {
            if (!IsInitialized)
            {
                IsInitialized = true;

                CurrentWorkoutRoutine = workoutRoutines.Dequeue();
                CurrentWorkoutSets = CurrentWorkoutRoutine is MainWorkoutRoutine mwr
                ? mwr.Sets as int? : null;
                durationWithSets = 0;

                timer.Start();
            }
            else
            {
                if (CurrentWorkoutRoutine is MainWorkoutRoutine)
                {
                    durationWithSets += (int)stopwatch.Elapsed.TotalSeconds;
                    CurrentWorkoutSets--;
                }
                else
                {
                    durationWithSets = (int)stopwatch.Elapsed.TotalSeconds;
                }

                if (currentWorkoutSets is null || CurrentWorkoutSets <= 0)
                {
                    workoutSession.Details.Add(new Models.Requests.WorkoutSessionDetail
                    {
                        WorkoutRoutineID = CurrentWorkoutRoutine.WorkoutRoutineID,
                        Duration = durationWithSets
                    });

                    if (!workoutRoutines.Any() && (CurrentWorkoutSets is null || CurrentWorkoutSets <= 0))
                    {
                        await navigationService.GoBackAsync();
                        return;
                    }

                    durationWithSets = 0;
                    CurrentWorkoutRoutine = workoutRoutines.Dequeue();
                    CurrentWorkoutSets = CurrentWorkoutRoutine is MainWorkoutRoutine mwr
                    ? mwr.Sets as int? : null;
                }
            }

            stopwatch.Restart();

            WorkoutRoutinePerformedCount = workoutPlan.WorkoutRoutines.Count - workoutRoutines.Count;
            WorkoutRoutineProgress = WorkoutRoutinePerformedCount * (1d / WorkoutRoutineCount);

            ButtonText = !workoutRoutines.Any() && (currentWorkoutSets is null || CurrentWorkoutSets == 1)
            ? "Finish" : "Skip";
        }

        private async Task Quit()
        {
            stopwatch.Stop();
            timer.Stop();
            IsLoaded = false;

            if (IsInitialized)
            {
                try
                {
                    await LoadingIndicator.Show("Recording Workout Session...");
                    await workoutService.AddWorkoutSession(workoutSession);
                }
                catch (HttpRequestExceptionEx ex)
                {
                    if (ex.StatusCode == HttpStatusCode.Unauthorized)
                    {
                        await LoadingIndicator.Hide();

                        await dialogService.DisplayMessageAsync("Unauthorized", ex.Message);
                        await navigationService.NavigateToRootAsync(nameof(LoginPage));
                        return;
                    }

                    if (ex.StatusCode == HttpStatusCode.NoContent)
                    {
                        await LoadingIndicator.Hide();

                        return;
                    }

                    await dialogService.DisplayMessageAsync("Error", "Request Timeout.");
                }
                catch
                {
                    await dialogService.DisplayMessageAsync("Error", "An unknown Error occured.");
                }
                finally
                {
                    await LoadingIndicator.Hide();
                }
            }
        }
    }
}

// First Algorithm for next routines
//if (HasWorkoutSets(0))
//{
//    CurrentWorkoutSets--;
//}

//ButtonText = HasWorkoutSets(1) || workoutRoutines.Any() ? "Skip" : "Finish";

//if (CurrentWorkoutRoutine != null &&
//    WorkoutSetsCompletedOrDefault() &&
//    workoutSession.Details.Count == workoutPlan.WorkoutRoutines.Count)
//{
//    stopwatch.Stop();
//    timer.Enabled = false;

//    var duration = durationWithSets != null
//        ? durationWithSets.Value + stopwatch.Elapsed.TotalSeconds
//        : stopwatch.Elapsed.TotalSeconds;

//    workoutSession.Details.Add(new Models.Requests.WorkoutSessionDetail
//    {
//        WorkoutRoutineID = CurrentWorkoutRoutine.WorkoutRoutineID,
//        Duration = (int)duration
//    });

//    await navigationService.GoBackAsync();
//    return;
//}

//if (durationWithSets != null)
//{
//    durationWithSets += (int)stopwatch.Elapsed.TotalSeconds;
//}


//if (WorkoutSetsCompletedOrDefault())
//{
//    var duration = durationWithSets != null
//        ? durationWithSets.Value
//        : stopwatch.Elapsed.TotalSeconds;

//    workoutSession.Details.Add(new Models.Requests.WorkoutSessionDetail
//    {
//        WorkoutRoutineID = CurrentWorkoutRoutine.WorkoutRoutineID,
//        Duration = (int)duration
//    });

//    CurrentWorkoutRoutine = workoutRoutines.Dequeue();

//    if (CurrentWorkoutRoutine is MainWorkoutRoutine mwr)
//    {
//        CurrentWorkoutSets = mwr.Sets;
//        durationWithSets = 0;
//    }
//    else
//    {
//        CurrentWorkoutSets = null;
//        durationWithSets = null;
//    }

//}

//if (!IsInitialized)
//{
//    IsInitialized = true;
//}
//if (!timer.Enabled)
//{
//    timer.Enabled = true;
//}

//stopwatch.Restart();

//WorkoutRoutinePerformedCount = workoutSession.Details.Count;
//WorkoutRoutineProgress = WorkoutRoutinePerformedCount * (1d / WorkoutRoutineCount);

// Second Algorithm for next routines
//if (workoutRoutines.Any())
//{
//    if (CurrentWorkoutRoutine is MainWorkoutRoutine)
//    {
//        durationWithSets += (int)stopwatch.Elapsed.TotalSeconds;
//        CurrentWorkoutSets--;
//    }
//    else
//    {
//        durationWithSets = (int)stopwatch.Elapsed.TotalSeconds;
//    }

//    if (CurrentWorkoutSets is null || CurrentWorkoutSets <= 0)
//    {
//        workoutSession.Details.Add(new Models.Requests.WorkoutSessionDetail
//        {
//            WorkoutRoutineID = CurrentWorkoutRoutine.WorkoutRoutineID,
//            Duration = durationWithSets
//        });

//        durationWithSets = 0;
//        CurrentWorkoutRoutine = workoutRoutines.Dequeue();
//        CurrentWorkoutSets = CurrentWorkoutRoutine is MainWorkoutRoutine mwr
//        ? mwr.Sets as int? : null;
//    }

//    stopwatch.Restart();
//    ButtonText = "Skip";
//    WorkoutRoutinePerformedCount = workoutSession.Details.Count + 1;
//    WorkoutRoutineProgress = WorkoutRoutinePerformedCount * (1d / WorkoutRoutineCount);
//}
//else if (CurrentWorkoutSets is null || CurrentWorkoutSets <= 0)
//{
//    if (CurrentWorkoutRoutine is MainWorkoutRoutine)
//    {
//        durationWithSets += (int)stopwatch.Elapsed.TotalSeconds;
//        CurrentWorkoutSets--;
//    }
//    else
//    {
//        durationWithSets = (int)stopwatch.Elapsed.TotalSeconds;
//    }

//    workoutSession.Details.Add(new Models.Requests.WorkoutSessionDetail
//    {
//        WorkoutRoutineID = CurrentWorkoutRoutine.WorkoutRoutineID,
//        Duration = durationWithSets
//    });

//    durationWithSets = 0;
//    CurrentWorkoutRoutine = workoutRoutines.Dequeue();
//    CurrentWorkoutSets = CurrentWorkoutRoutine is MainWorkoutRoutine mwr
//    ? mwr.Sets as int? : null;

//    stopwatch.Restart();
//    ButtonText = CurrentWorkoutSets is null || CurrentWorkoutSets > 0
//        ? "Finish" : "Skip";
//}
//{
//    await navigationService.GoBackAsync();
//    return;
//}