using Microsoft.Toolkit.Mvvm.ComponentModel;
using Microsoft.Toolkit.Mvvm.Input;
using PerfectFit.UI.Contracts.Services;
using PerfectFit.UI.Models.Responses.Activities;
using PerfectFit.UI.Utility;
using PerfectFit.UI.Views;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.Linq;
using System.Net;
using System.Text;
using System.Threading.Tasks;
using Xamarin.CommunityToolkit.UI.Views;

namespace PerfectFit.UI.ViewModels.DashboardVM
{
    public class ActivityViewModel : ObservableObject
    {
        private LayoutState currentState;
        private bool hasData;
        private readonly INavigationService navigationService;
        private readonly IAccountService accountService;
        private readonly IDialogService dialogService;
        private ObservableCollection<Activity> activities;
        private DateTime activityDate;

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

        public ObservableCollection<Activity> Activities
        {
            get => activities;
            set => SetProperty(ref activities, value);
        }

        public DateTime ActivityDate
        {
            get => activityDate;
            set => SetProperty(ref activityDate, value);
        }

        public IRelayCommand ViewActivitiesCommand { get; }

        public ActivityViewModel(INavigationService navigationService, IAccountService accountService, IDialogService dialogService)
        {
            this.navigationService = navigationService;
            this.accountService = accountService;
            this.dialogService = dialogService;

            ActivityDate = DateTime.Now;
            HasData = false;

            ViewActivitiesCommand = new AsyncRelayCommand(ViewActivities);
        }

        private async Task ViewActivities()
        {
            try
            {
                CurrentState = LayoutState.Loading;

                var list = await accountService.GetActivitiesAsync(ActivityDate);
                Activities = list != null ? new ObservableCollection<Activity>(list) : new ObservableCollection<Activity>();
                HasData = Activities?.Any() ?? false;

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
