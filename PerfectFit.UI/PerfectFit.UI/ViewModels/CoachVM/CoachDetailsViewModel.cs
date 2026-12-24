using Microsoft.Toolkit.Mvvm.ComponentModel;
using Microsoft.Toolkit.Mvvm.Input;
using Microsoft.Toolkit.Mvvm.Messaging;
using PerfectFit.UI.Contracts.Services;
using PerfectFit.UI.Messages;
using PerfectFit.UI.Models.Responses.Coaches;
using PerfectFit.UI.Utility;
using PerfectFit.UI.Views;
using System;
using System.Collections.Generic;
using System.Net;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.UI.ViewModels.CoachVM
{
    public class CoachDetailsViewModel : ObservableObject
    {
        private Coach coach;
        private readonly INavigationService navigationService;
        private readonly IDialogService dialogService;
        private readonly ICoachService coachService;
        private bool isNotSelected;

        public bool IsNotSelected
        {
            get => isNotSelected;
            set => SetProperty(ref isNotSelected, value);
        }

        public Coach Coach
        {
            get => coach;
            set => SetProperty(ref coach, value);
        }

        public IRelayCommand SelectCoachCommand { get; }

        public CoachDetailsViewModel(
            INavigationService navigationService,
            IDialogService dialogService,
            ICoachService coachService)
        {
            Coach = new Coach();

            SelectCoachCommand = new AsyncRelayCommand(SelectCoach, CanSelectCoach);

            this.navigationService = navigationService;
            this.dialogService = dialogService;
            this.coachService = coachService;

            WeakReferenceMessenger.Default.Register<CoachDetailsViewModel, CoachMessage, int>(this, 3, (r, v) => r.Coach = v.Value);
            WeakReferenceMessenger.Default.Register<CoachDetailsViewModel, EntityIDMessage, int>(this, 200, (r, v) => r.NotifyCanSelectCoach(v));
        }

        private async Task SelectCoach()
        {
            if (await dialogService.DisplayMessageAsync("Confirmation", "Are you sure you want to select this Coach?", "Yes", "No"))
            {
                try
                {
                    await LoadingIndicator.Show("Selecting Coach...");
                    await coachService.SetCoachAsync(coach.CoachID);
                    await LoadingIndicator.Hide();

                    await dialogService.DisplayMessageAsync("Result", "Coach is now Selected.");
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

        private bool CanSelectCoach()
        {
            return isNotSelected;
        }

        public void NotifyCanSelectCoach(EntityIDMessage message)
        {
            IsNotSelected = !(message.Value.HasValue && (message.Value.Value == Coach.CoachID));
            SelectCoachCommand.NotifyCanExecuteChanged();
        }
    }
}
