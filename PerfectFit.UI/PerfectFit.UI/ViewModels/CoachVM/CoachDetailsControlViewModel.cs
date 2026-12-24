using Microsoft.Toolkit.Mvvm.ComponentModel;
using Microsoft.Toolkit.Mvvm.Input;
using Microsoft.Toolkit.Mvvm.Messaging;
using PerfectFit.UI.Contracts.Services;
using PerfectFit.UI.Messages;
using PerfectFit.UI.Models.Responses.Coaches;
using PerfectFit.UI.Views.CoachV;
using System;
using System.Collections.Generic;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.UI.ViewModels.CoachVM
{
    public class CoachDetailsControlViewModel : ObservableObject
    {
        private Coach coach;
        private readonly ICoachService coachService;
        private readonly INavigationService navigationService;

        public Coach Coach
        {
            get => coach;
            set => SetProperty(ref coach, value);
        }

        public IRelayCommand ViewMealPlansCommand { get; }
        public IRelayCommand ViewWorkoutPlansCommand { get; }

        public CoachDetailsControlViewModel(ICoachService coachService, INavigationService navigationService)
        {
            this.coachService = coachService;
            this.navigationService = navigationService;
            ViewMealPlansCommand = new AsyncRelayCommand(ViewMealPlans);
            ViewWorkoutPlansCommand = new AsyncRelayCommand(ViewWorkoutPlans);

            WeakReferenceMessenger.Default.Register<CoachDetailsControlViewModel, UpdateCoachMessage, int>(this, 1, async (r, v) => Coach = await coachService.GetSelectedCoachAsync(true));
            WeakReferenceMessenger.Default.Register<CoachDetailsControlViewModel, CoachMessage, int>(this, 2, (r, v) => r.Coach = v.Value);
        }

        private async Task ViewMealPlans()
        {
            await navigationService.NavigateAsync(nameof(CoachPreferredMealPlanPage));
            WeakReferenceMessenger.Default.Send(new MealPlanListMessage(Coach.PreferredMealPlans), 1);
        }

        private async Task ViewWorkoutPlans()
        {
            await navigationService.NavigateAsync(nameof(CoachPreferredWorkoutPlanPage));
            WeakReferenceMessenger.Default.Send(new WorkoutPlanListMessage(Coach.PreferredWorkoutPlans), 1);
        }
    }
}
