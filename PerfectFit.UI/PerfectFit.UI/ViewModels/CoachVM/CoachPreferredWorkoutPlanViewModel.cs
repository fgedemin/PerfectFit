using Microsoft.Toolkit.Mvvm.ComponentModel;
using Microsoft.Toolkit.Mvvm.Input;
using Microsoft.Toolkit.Mvvm.Messaging;
using PerfectFit.UI.Contracts.Services;
using PerfectFit.UI.Messages;
using PerfectFit.UI.Models.Responses.WorkoutPlans;
using PerfectFit.UI.Views.CoachV;
using System;
using System.Collections.Generic;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.UI.ViewModels.CoachVM
{
    public class CoachPreferredWorkoutPlanViewModel : ObservableObject
    {
        private List<WorkoutPlan> workoutPlans;
        private readonly INavigationService navigationService;

        public List<WorkoutPlan> WorkoutPlans
        {
            get => workoutPlans;
            set => SetProperty(ref workoutPlans, value);
        }

        public IRelayCommand ViewWorkoutPlanDetails { get; }

        public CoachPreferredWorkoutPlanViewModel(INavigationService navigationService)
        {
            this.navigationService = navigationService;

            WorkoutPlans = new List<WorkoutPlan>();
            ViewWorkoutPlanDetails = new AsyncRelayCommand<WorkoutPlan>(ViewSelectedWorkoutPlanOnList);

            WeakReferenceMessenger.Default.Register<CoachPreferredWorkoutPlanViewModel, WorkoutPlanListMessage, int>(this, 1, (r, v) => r.WorkoutPlans = v.Value);
        }

        private async Task ViewSelectedWorkoutPlanOnList(WorkoutPlan workoutPlan)
        {
            await navigationService.NavigateAsync(nameof(CoachPreferredWorkoutPlanDetailsPage));
            WeakReferenceMessenger.Default.Send(new WorkoutPlanMessage(workoutPlan), 1);
        }
    }
}
