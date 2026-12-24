using Microsoft.Toolkit.Mvvm.ComponentModel;
using Microsoft.Toolkit.Mvvm.Input;
using Microsoft.Toolkit.Mvvm.Messaging;
using PerfectFit.UI.Contracts.Services;
using PerfectFit.UI.Messages;
using PerfectFit.UI.Models.Responses.MealPlans;
using PerfectFit.UI.Views;
using PerfectFit.UI.Views.CoachV;
using System;
using System.Collections.Generic;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.UI.ViewModels.CoachVM
{
    public class CoachPreferredMealPlanViewModel : ObservableObject
    {
        private List<MealPlan> mealPlans;
        private readonly INavigationService navigationService;

        public List<MealPlan> MealPlans
        {
            get => mealPlans;
            set => SetProperty(ref mealPlans, value);
        }

        public IRelayCommand ViewMealPlanDetails { get; }

        public CoachPreferredMealPlanViewModel(INavigationService navigationService)
        {
            this.navigationService = navigationService;

            MealPlans = new List<MealPlan>();
            ViewMealPlanDetails = new AsyncRelayCommand<MealPlan>(ViewSelectedMealPlanOnList);

            WeakReferenceMessenger.Default.Register<CoachPreferredMealPlanViewModel, MealPlanListMessage, int>(this, 1, (r, v) => r.MealPlans = v.Value);
        }

        private async Task ViewSelectedMealPlanOnList(MealPlan mealPlan)
        {
            await navigationService.NavigateAsync(nameof(CoachPreferredMealPlanDetailsPage));
            WeakReferenceMessenger.Default.Send(new MealPlanMessage(mealPlan), 2);
        }
    }
}
