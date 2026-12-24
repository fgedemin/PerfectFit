using Microsoft.Toolkit.Mvvm.ComponentModel;
using Microsoft.Toolkit.Mvvm.Input;
using Microsoft.Toolkit.Mvvm.Messaging;
using PerfectFit.UI.Contracts.Services;
using PerfectFit.UI.Messages;
using PerfectFit.UI.Models.Responses.MealPlans;
using PerfectFit.UI.Views;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.UI.ViewModels.MealPlanVM
{
    public class MealPlanDetailsControlViewModel : ObservableObject
    {
        private MealPlan mealPlan;
        private List<MealsByDayOfWeekGroup> groupedMeals;
        private readonly INavigationService navigationService;
        private readonly IDialogService dialogService;
        private readonly IMealPlanService mealPlanService;

        public MealPlan MealPlan
        {
            get => mealPlan;
            set => SetProperty(ref mealPlan, value);
        }

        public List<MealsByDayOfWeekGroup> GroupedMeals
        {
            get => groupedMeals;
            set => SetProperty(ref groupedMeals, value);
        }

        public IRelayCommand ViewMealsCommand { get; }

        public MealPlanDetailsControlViewModel(
            INavigationService navigationService, 
            IDialogService dialogService, 
            IMealPlanService mealPlanService)
        {
            this.navigationService = navigationService;
            this.dialogService = dialogService;
            this.mealPlanService = mealPlanService;

            GroupedMeals = new List<MealsByDayOfWeekGroup>();
            MealPlan = new MealPlan();

            ViewMealsCommand = new AsyncRelayCommand<Meal>(ViewMeal);

            WeakReferenceMessenger.Default.Register<MealPlanDetailsControlViewModel, MealPlanMessage, int>(this, 2, (r, v) => r.GetMealPlan(v));
            WeakReferenceMessenger.Default.Register<MealPlanDetailsControlViewModel, UpdateMealPlanMessage, int>(this, 1, async (r, v) => await r.UpdateMealPlan());
        }

        private async Task ViewMeal(Meal meal)
        {
            await navigationService.NavigateAsync(nameof(MealDetailsPage));
            WeakReferenceMessenger.Default.Send(new MealMessage(meal), 1);
        }

        private void GetMealPlan(MealPlanMessage message)
        {
            SetMealPlan(message.Value);
        }

        private async Task UpdateMealPlan()
        {
            var mealPlan = await mealPlanService.GetSelectedMealPlanAsync(true);
            SetMealPlan(mealPlan);
        }

        private void SetMealPlan(MealPlan mealPlan)
        {
            MealPlan = mealPlan;

            GroupedMeals = mealPlan?
                .Meals
                .GroupBy(e => e.DayOfWeek)
                .Select(e => new MealsByDayOfWeekGroup(e.Key, e.OrderBy(m => m.MealType).ToList()))
                .OrderBy(e => e.DayOfWeek)
                .ToList();
        }
    }
}
