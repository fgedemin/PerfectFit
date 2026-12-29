using System.Diagnostics;
using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Features.Workouts;
using PerfectFit.Client.Core.Models.Responses.WorkoutPlans;
using RequestWorkoutSessionDetail = PerfectFit.Client.Core.Models.Requests.WorkoutSessionDetail;
using Timer = System.Timers.Timer;

namespace PerfectFit.Client.Core.ViewModels.Workouts;

public sealed partial class WorkoutSessionViewModel : ViewModelBase, INavigationAware<WorkoutPlan>, IDisposable
{
    private readonly Timer timer;
    private readonly Stopwatch stopwatch = new();
    private readonly List<RequestWorkoutSessionDetail> recordedDetails = [];
    private Queue<WorkoutRoutine> remainingRoutines = new();
    private WorkoutPlan workoutPlan = new();
    private int durationWithSets;
    private bool hasSubmitted;

    [ObservableProperty]
    public partial WorkoutRoutine? CurrentWorkoutRoutine { get; set; }

    [ObservableProperty]
    public partial int WorkoutRoutinePerformedCount { get; set; }

    [ObservableProperty]
    public partial int WorkoutRoutineCount { get; set; }

    [ObservableProperty]
    public partial double WorkoutRoutineProgress { get; set; }

    [ObservableProperty]
    public partial string ButtonText { get; set; }

    [ObservableProperty]
    public partial bool IsInitialized { get; set; }

    [ObservableProperty]
    public partial bool IsLoaded { get; set; }

    [ObservableProperty]
    [NotifyPropertyChangedFor(nameof(HasCurrentSets))]
    public partial int? CurrentWorkoutSets { get; set; }

    public bool HasCurrentSets => CurrentWorkoutSets is > 0;

    [ObservableProperty]
    public partial string WorkoutPlanName { get; set; }

    public int WorkoutDurationInSeconds => (int)stopwatch.Elapsed.TotalSeconds;

    public WorkoutSessionViewModel(
        ISender sender,
        INavigationService navigation,
        INotifier notifier,
        ILoadingService loading)
        : base(sender, navigation, notifier, loading)
    {
        ButtonText = "Start";
        WorkoutPlanName = string.Empty;

        timer = new Timer(100);
        timer.Elapsed += OnTimerElapsed;
    }

    Task INavigationAware<WorkoutPlan>.OnNavigatedToAsync(WorkoutPlan parameter, CancellationToken _)
    {
        workoutPlan = parameter ?? new WorkoutPlan();
        WorkoutPlanName = workoutPlan.Name;
        remainingRoutines = new Queue<WorkoutRoutine>(workoutPlan.WorkoutRoutines ?? []);
        recordedDetails.Clear();
        hasSubmitted = false;

        timer.Stop();
        stopwatch.Reset();
        ButtonText = "Start";
        WorkoutRoutineCount = workoutPlan.WorkoutRoutines?.Count ?? 0;
        WorkoutRoutinePerformedCount = 0;
        WorkoutRoutineProgress = 0;
        durationWithSets = 0;
        CurrentWorkoutSets = null;
        CurrentWorkoutRoutine = null;
        IsInitialized = false;
        IsLoaded = true;
        OnPropertyChanged(nameof(WorkoutDurationInSeconds));
        return Task.CompletedTask;
    }

    private void OnTimerElapsed(object? sender, System.Timers.ElapsedEventArgs e)
    {
        if (CurrentWorkoutRoutine is not null
            && (remainingRoutines.Count > 0 || CurrentWorkoutSets is null || CurrentWorkoutSets > 1)
            && stopwatch.Elapsed.TotalSeconds >= CurrentWorkoutRoutine.Duration
            && ButtonText != "Next")
        {
            ButtonText = "Next";
        }

        OnPropertyChanged(nameof(WorkoutDurationInSeconds));
    }

    [RelayCommand]
    private async Task NextRoutineAsync()
    {
        if (IsInitialized is false)
        {
            if (remainingRoutines.Count == 0)
            {
                await Notifier.ShowAsync("This workout plan has no routines.", NotifierKind.Info);
                return;
            }

            IsInitialized = true;
            CurrentWorkoutRoutine = remainingRoutines.Dequeue();
            CurrentWorkoutSets = CurrentWorkoutRoutine is MainWorkoutRoutine main ? main.Sets : null;
            durationWithSets = 0;
            timer.Start();
        }
        else if (CurrentWorkoutRoutine is not null)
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

            if (CurrentWorkoutSets is null || CurrentWorkoutSets <= 0)
            {
                recordedDetails.Add(new RequestWorkoutSessionDetail
                {
                    WorkoutRoutineID = CurrentWorkoutRoutine.WorkoutRoutineID,
                    Duration = Math.Max(1, durationWithSets)
                });

                if (remainingRoutines.Count == 0)
                {
                    await FinishAndRecordAsync();
                    await Navigation.PopAsync();
                    return;
                }

                durationWithSets = 0;
                CurrentWorkoutRoutine = remainingRoutines.Dequeue();
                CurrentWorkoutSets = CurrentWorkoutRoutine is MainWorkoutRoutine main ? main.Sets : null;
            }
        }

        stopwatch.Restart();

        WorkoutRoutinePerformedCount = Math.Max(0, WorkoutRoutineCount - remainingRoutines.Count);
        WorkoutRoutineProgress = WorkoutRoutineCount > 0
            ? (double)WorkoutRoutinePerformedCount / WorkoutRoutineCount
            : 0;

        ButtonText = remainingRoutines.Count == 0 && (CurrentWorkoutSets is null || CurrentWorkoutSets == 1)
            ? "Finish"
            : "Skip";
    }

    [RelayCommand]
    private Task QuitAsync()
    {
        return FinishAndRecordAsync();
    }

    private async Task FinishAndRecordAsync()
    {
        stopwatch.Stop();
        timer.Stop();
        IsLoaded = false;

        if (IsInitialized is false || hasSubmitted || recordedDetails.Count == 0)
        {
            return;
        }

        hasSubmitted = true;

        var ok = await ExecuteSafeAsync(
            async () =>
            {
                await Sender.Send(new RecordWorkoutSessionCommand([.. recordedDetails]));
            },
            loadingMessage: "Recording Workout Session...");

        if (ok)
        {
            await Notifier.ShowAsync("Workout session recorded.", NotifierKind.Success);
        }
    }

    public void Dispose()
    {
        timer.Elapsed -= OnTimerElapsed;
        timer.Stop();
        timer.Dispose();
    }
}
