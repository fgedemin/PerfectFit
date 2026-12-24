using Microsoft.Toolkit.Mvvm.ComponentModel;
using Microsoft.Toolkit.Mvvm.Input;
using Microsoft.Toolkit.Mvvm.Messaging;
using PerfectFit.UI.Contracts.Services;
using PerfectFit.UI.Messages;
using PerfectFit.UI.Models.Responses.Coaches;
using PerfectFit.UI.Utility;
using PerfectFit.UI.Views;
using PerfectFit.UI.Views.CoachV;
using System;
using System.Collections.Generic;
using System.Net;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.UI.ViewModels.CoachVM
{
    public class SelectedCoachDetailsViewModel : ObservableObject
    {
        private readonly INavigationService navigationService;
        private readonly IDialogService dialogService;
        private readonly ICoachService coachService;

        public IRelayCommand RateCoachCommand { get; }
        public IRelayCommand RemoveCoachCommand { get; }

        public SelectedCoachDetailsViewModel(
            INavigationService navigationService,
            IDialogService dialogService,
            ICoachService coachService)
        {
            RateCoachCommand = new AsyncRelayCommand(RateCoach);
            RemoveCoachCommand = new AsyncRelayCommand(RemoveCoach);
            this.navigationService = navigationService;
            this.dialogService = dialogService;
            this.coachService = coachService;
        }

        private async Task RateCoach()
        {
            await navigationService.NavigateAsync(nameof(RateCoachPage));
        }

        private async Task RemoveCoach()
        {
            if (await dialogService.DisplayMessageAsync("Warning", "Are you sure you want to remove your selected Coach?", "Yes", "No"))
            {
                try
                {
                    await LoadingIndicator.Show("Removing Selected Coach from your Account...");
                    await coachService.RemoveCoachAsync();
                    await LoadingIndicator.Hide();

                    await dialogService.DisplayMessageAsync("Result", "Coach Removed from your Account.");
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
