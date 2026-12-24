using Microsoft.Toolkit.Mvvm.ComponentModel;
using Microsoft.Toolkit.Mvvm.Input;
using Microsoft.Toolkit.Mvvm.Messaging;
using PerfectFit.UI.Contracts.Services;
using PerfectFit.UI.Messages;
using PerfectFit.UI.Models.Responses.MealPlans;
using PerfectFit.UI.Utility;
using PerfectFit.UI.Views;
using PerfectFit.UI.Views.MealPlanV;
using System.Net;
using System.Threading.Tasks;

namespace PerfectFit.UI.ViewModels.MealPlanVM
{
    public class SelectedMealPlanDetailsViewModel : ObservableObject
    {
        private MealPlan mealPlan;
        private readonly IMealPlanService mealPlanService;
        private readonly INavigationService navigationService;
        private readonly IDialogService dialogService;

        public MealPlan MealPlan
        {
            get => mealPlan;
            set => SetProperty(ref mealPlan, value);
        }

        public IRelayCommand RateMealPlanCommand { get; }
        public IRelayCommand RemoveMealPlanCommand { get; }

        public SelectedMealPlanDetailsViewModel(IMealPlanService mealPlanService, INavigationService navigationService, IDialogService dialogService)
        {
            MealPlan = new MealPlan();

            RateMealPlanCommand = new AsyncRelayCommand(RateMealPlan);
            RemoveMealPlanCommand = new AsyncRelayCommand(RemoveMealPlan);
            this.mealPlanService = mealPlanService;
            this.navigationService = navigationService;
            this.dialogService = dialogService;
            WeakReferenceMessenger.Default.Register<SelectedMealPlanDetailsViewModel, MealPlanMessage, int>(this, 4, (r, v) => r.MealPlan = v.Value);
            
        }

        private async Task RateMealPlan()
        {
            await navigationService.NavigateAsync(nameof(RateMealPlanPage));
        }

        private async Task RemoveMealPlan()
        {
            if (await dialogService.DisplayMessageAsync("Warning", "Are you sure you want to remove your selected Meal Plan?", "Yes", "No"))
            {
                try
                {
                    await LoadingIndicator.Show("Removing Selected Meal Plan from your Account...");
                    await mealPlanService.RemoveMealPlanAsync();
                    await LoadingIndicator.Hide();
                    WeakReferenceMessenger.Default.Send(new UpdateMealPlanMessage(), 1);
                    WeakReferenceMessenger.Default.Send(new UpdateMealPlanMessage(), 2);

                    await dialogService.DisplayMessageAsync("Result", "Meal Plan Removed from your Account.");
                    await navigationService.GoBackAsync();

                }
                catch (HttpRequestExceptionEx ex)
                {
                    if (ex.StatusCode == HttpStatusCode.Unauthorized)
                    {
                        await dialogService.DisplayMessageAsync("Unauthorized", ex.Message);
                        await navigationService.NavigateToRootAsync(nameof(LoginPage));
                        return;
                    }

                    await LoadingIndicator.Hide();
                    await dialogService.DisplayMessageAsync($"Error [{(int)ex.StatusCode}]", ex.Message);
                }
                catch
                {
                    await LoadingIndicator.Hide();
                    await dialogService.DisplayMessageAsync("Error", "An unknown error occured.");
                }
            }
        }
    }
}
