using Microsoft.Toolkit.Mvvm.ComponentModel;
using Microsoft.Toolkit.Mvvm.Input;
using Microsoft.Toolkit.Mvvm.Messaging;
using PerfectFit.UI.Contracts.Services;
using PerfectFit.UI.Messages;
using PerfectFit.UI.Models.Responses.WorkoutPlans;
using PerfectFit.UI.Utility;
using PerfectFit.UI.Views;
using PerfectFit.UI.Views.WorkoutPlanV;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.Linq;
using System.Net;
using System.Text;
using System.Threading.Tasks;
using Xamarin.CommunityToolkit.UI.Views;

namespace PerfectFit.UI.ViewModels
{
    public class WorkoutPlanViewModel : ObservableObject
    {
        private ObservableCollection<WorkoutPlan> workoutPlans;
        private readonly INavigationService navigationService;
        private readonly IWorkoutService workoutService;
        private readonly IDialogService dialogService;
        private LayoutState currentState;
        private string errorMessage;
        private bool hasData;
        private WorkoutPlan selectedWorkoutPlan;

        public bool HasData
        {
            get => hasData;
            set => SetProperty(ref hasData, value);
        }

        public LayoutState CurrentState
        {
            get => currentState;
            set => SetProperty(ref currentState, value);
        }

        public string ErrorMessage
        {
            get => errorMessage;
            set => SetProperty(ref errorMessage, value);
        }

        public ObservableCollection<WorkoutPlan> WorkoutPlans
        {
            get => workoutPlans;
            set => SetProperty(ref workoutPlans, value);
        }

        public IRelayCommand LoadWorkoutPlansCommand { get; }
        public IRelayCommand ViewWorkoutPlanDetailsCommand { get; }
        public IRelayCommand StartWorkoutSessionCommand { get; }
        public IRelayCommand WorkoutPlanSelectedCommand { get; }

        public WorkoutPlanViewModel(
            INavigationService navigationService,
            IWorkoutService workoutService,
            IDialogService dialogService)
        {
            this.navigationService = navigationService;
            this.workoutService = workoutService;
            this.dialogService = dialogService;

            LoadWorkoutPlansCommand = new AsyncRelayCommand(LoadWorkoutPlans);
            ViewWorkoutPlanDetailsCommand = new AsyncRelayCommand(ViewWorkoutPlanDetails, () => selectedWorkoutPlan != null);
            StartWorkoutSessionCommand = new AsyncRelayCommand(StartWorkoutSession, () => selectedWorkoutPlan != null);
            WorkoutPlanSelectedCommand = new RelayCommand<WorkoutPlan>(WorkoutPlanSelected);
        }

        private void WorkoutPlanSelected(WorkoutPlan workoutPlan)
        {
            selectedWorkoutPlan = workoutPlan;
            ViewWorkoutPlanDetailsCommand.NotifyCanExecuteChanged();
            StartWorkoutSessionCommand.NotifyCanExecuteChanged();
        }

        private async Task LoadWorkoutPlans()
        {
            try
            {
                CurrentState = LayoutState.Loading;

                var list = await workoutService.GetWorkoutPlansAsync(false);
                WorkoutPlans = new ObservableCollection<WorkoutPlan>(list);
                HasData = WorkoutPlans.Any();

                CurrentState = LayoutState.None;
            }
            catch(HttpRequestExceptionEx ex)
            {
                CurrentState = LayoutState.Error;

                if (ex.StatusCode == HttpStatusCode.NoContent)
                {
                    ErrorMessage = ex.Message;
                    return;
                }
                else if (ex.StatusCode == HttpStatusCode.Unauthorized)
                {
                    await dialogService.DisplayMessageAsync("Unauthorized", ex.Message);
                    await navigationService.NavigateToRootAsync(nameof(LoginPage));
                    return;
                }

                ErrorMessage = "Request Timeout.";
            }
            catch
            {
                CurrentState = LayoutState.Error;
                ErrorMessage = "An Unknown Error Occured.";
            }

            selectedWorkoutPlan = null;
        }

        private async Task ViewWorkoutPlanDetails()
        {
            await navigationService.NavigateAsync(nameof(WorkoutPlanDetailsPage));
            WeakReferenceMessenger.Default.Send(new WorkoutPlanMessage(selectedWorkoutPlan), 1);
        }

        private async Task StartWorkoutSession()
        {
            await navigationService.NavigateAsync(nameof(WorkoutSessionPage));
            WeakReferenceMessenger.Default.Send(new WorkoutPlanMessage(selectedWorkoutPlan), 2);
        }
    }
}
