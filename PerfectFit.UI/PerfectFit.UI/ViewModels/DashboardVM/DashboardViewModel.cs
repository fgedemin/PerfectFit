using Microsoft.Toolkit.Mvvm.ComponentModel;
using Microsoft.Toolkit.Mvvm.Input;
using Microsoft.Toolkit.Mvvm.Messaging;
using PerfectFit.UI.Contracts.Services;
using PerfectFit.UI.Messages;
using PerfectFit.UI.Models.Responses.Accounts;
using PerfectFit.UI.Utility;
using PerfectFit.UI.Views;
using PerfectFit.UI.Views.DashboardV;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Text;
using System.Threading.Tasks;
using Xamarin.CommunityToolkit.UI.Views;

namespace PerfectFit.UI.ViewModels
{
    public class DashboardViewModel : ObservableObject
    {
        private readonly IAccountService accountService;
        private readonly INavigationService navigationService;
        private readonly IMealPlanService mealPlanService;
        private readonly IDialogService dialogService;
        private Account account;
        private bool hasMealPlanSelected;
        private LayoutState currentState;

        public LayoutState CurrentState
        {
            get => currentState;
            set => SetProperty(ref currentState, value);
        }

        public Account Account
        {
            get => account;
            set => SetProperty(ref account, value);
        }

        public bool HasMealPlanSelected
        {
            get => hasMealPlanSelected;
            set => SetProperty(ref hasMealPlanSelected, value);
        }

        public IRelayCommand LoadAccountCommand { get; }
        public IRelayCommand ViewMealsTodayCommand { get; }
        public IRelayCommand ViewActivitiesCommand { get; }

        public DashboardViewModel(IAccountService accountService, INavigationService navigationService, IMealPlanService mealPlanService, IDialogService dialogService)
        {
            this.accountService = accountService;
            this.navigationService = navigationService;
            this.mealPlanService = mealPlanService;
            this.dialogService = dialogService;

            LoadAccountCommand = new AsyncRelayCommand(LoadAccount);
            ViewMealsTodayCommand = new AsyncRelayCommand(ViewMealsToday);
            ViewActivitiesCommand = new AsyncRelayCommand(ViewActivities);

            WeakReferenceMessenger.Default.Register<DashboardViewModel, UpdateAccountMessage, int>(this, 1, async (r, v) => await r.UpdateAccount());
            WeakReferenceMessenger.Default.Register<DashboardViewModel, UpdateMealPlanMessage, int>(this, 2, async (r, v) => await r.UpdateSelectedMealPlan());
        }

        private async Task ViewActivities()
        {
            await navigationService.NavigateAsync(nameof(ActivityPage));
        }

        private async Task ViewMealsToday()
        {
            await navigationService.NavigateAsync(nameof(MealsTodayPage));
            WeakReferenceMessenger.Default.Send(new UpdateMealsTodayMessage(), 1);
        }

        private async Task LoadAccount()
        {
            try
            {
                CurrentState = LayoutState.Loading;
                Send(Account.Default);

                Account = await accountService.GetAccountAsync();

                var mealPlan = await mealPlanService.GetSelectedMealPlanAsync();
                HasMealPlanSelected = mealPlan != null;

                Send(Account);
                CurrentState = LayoutState.None;
            }
            catch (HttpRequestExceptionEx ex)
            {
                if (ex.StatusCode == HttpStatusCode.Unauthorized)
                {
                    await dialogService.DisplayMessageAsync("Unauthorized", ex.Message);
                    await navigationService.NavigateToRootAsync(nameof(LoginPage));
                    return;
                }

                CurrentState = LayoutState.Error;
            }
            catch
            {
                CurrentState = LayoutState.Error;
            }
        }

        private static void Send(Account account)
        {
            WeakReferenceMessenger.Default.Send(new PersonalInformationMessage(account.PersonalInformation), 1);
            WeakReferenceMessenger.Default.Send(new AnthropometryMessage(account.Anthropometries), 1);
        }

        private async Task UpdateAccount()
        {
            try
            {
                CurrentState = LayoutState.Loading;
                
                Account = await accountService.GetAccountAsync(true);
                Send(Account);

                CurrentState = LayoutState.None;
            }
            catch (HttpRequestExceptionEx ex)
            {
                if (ex.StatusCode == HttpStatusCode.Unauthorized)
                {
                    await dialogService.DisplayMessageAsync("Unauthorized", ex.Message);
                    await navigationService.NavigateToRootAsync(nameof(LoginPage));
                    return;
                }

                CurrentState = LayoutState.Error;
            }
            catch
            {
                CurrentState = LayoutState.Error;
            }
        }

       private async Task UpdateSelectedMealPlan()
        {
            try
            {
                CurrentState = LayoutState.Loading;

                var mealPlan = await mealPlanService.GetSelectedMealPlanAsync();
                HasMealPlanSelected = mealPlan != null;

                CurrentState = LayoutState.None;
            }
            catch (HttpRequestExceptionEx ex)
            {
                if (ex.StatusCode == HttpStatusCode.Unauthorized)
                {
                    await dialogService.DisplayMessageAsync("Unauthorized", ex.Message);
                    await navigationService.NavigateToRootAsync(nameof(LoginPage));
                    return;
                }

                CurrentState = LayoutState.Error;
            }
            catch
            {
                CurrentState = LayoutState.Error;
            }
        }
    }
}
