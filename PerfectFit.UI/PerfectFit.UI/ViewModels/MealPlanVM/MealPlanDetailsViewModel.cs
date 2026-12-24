using Microsoft.Toolkit.Mvvm.ComponentModel;
using Microsoft.Toolkit.Mvvm.Input;
using Microsoft.Toolkit.Mvvm.Messaging;
using PerfectFit.UI.Contracts.Services;
using PerfectFit.UI.Messages;
using PerfectFit.UI.Models.Responses.MealPlans;
using PerfectFit.UI.Utility;
using PerfectFit.UI.Views;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.UI.ViewModels
{
    public class MealPlanDetailsViewModel : ObservableObject
    {
        private MealPlan mealPlan;
        private readonly INavigationService navigationService;
        private readonly IDialogService dialogService;
        private readonly IMealPlanService mealPlanService;
        private bool isNotSelected;

        public bool IsNotSelected
        {
            get => isNotSelected;
            set => SetProperty(ref isNotSelected, value);
        }

        public MealPlan MealPlan
        {
            get => mealPlan;
            set => SetProperty(ref mealPlan, value);
        }

        public IRelayCommand SelectMealPlanCommand { get; }

        public MealPlanDetailsViewModel(
            INavigationService navigationService,
            IDialogService dialogService,
            IMealPlanService mealPlanService)
        {
            MealPlan = new MealPlan();

            SelectMealPlanCommand = new AsyncRelayCommand(SelectMealPlan, CanSelectMealPlan);

            this.navigationService = navigationService;
            this.dialogService = dialogService;
            this.mealPlanService = mealPlanService;

            WeakReferenceMessenger.Default.Register<MealPlanDetailsViewModel, MealPlanMessage, int>(this, 3, (r, v) => r.MealPlan = v.Value);
            WeakReferenceMessenger.Default.Register<MealPlanDetailsViewModel, EntityIDMessage, int>(this, 100, (r, v) => r.NotifyCanSelectMealPlan(v));
        }

        private void NotifyCanSelectMealPlan(EntityIDMessage message)
        {
            IsNotSelected = !(message.Value.HasValue && (message.Value.Value == MealPlan.MealPlanID));
            SelectMealPlanCommand.NotifyCanExecuteChanged();
        }

        private bool CanSelectMealPlan()
        {
            return isNotSelected;
        }

        private async Task SelectMealPlan()
        {
            if (await dialogService.DisplayMessageAsync("Confirmation", "Are you sure you want to select this Meal Plan?", "Yes", "No"))
            {
                try
                {
                    await LoadingIndicator.Show("Setting a new Meal Plan...");
                    await mealPlanService.SetMealPlanAsync(MealPlan.MealPlanID);
                    await LoadingIndicator.Hide();
                    WeakReferenceMessenger.Default.Send(new UpdateMealPlanMessage(), 1);
                    WeakReferenceMessenger.Default.Send(new UpdateMealPlanMessage(), 2);


                    await dialogService.DisplayMessageAsync("Result", "Meal Plan is now set.");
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
