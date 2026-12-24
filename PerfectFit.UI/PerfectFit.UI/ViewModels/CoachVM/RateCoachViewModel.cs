using Microsoft.Toolkit.Mvvm.ComponentModel;
using Microsoft.Toolkit.Mvvm.Input;
using Microsoft.Toolkit.Mvvm.Messaging;
using PerfectFit.UI.Contracts.Services;
using PerfectFit.UI.Messages;
using PerfectFit.UI.Models.Requests;
using PerfectFit.UI.Utility;
using PerfectFit.UI.Views;
using System;
using System.Collections.Generic;
using System.Net;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.UI.ViewModels.CoachVM
{
    public class RateCoachViewModel : ObservableObject
    {
        private AddRating rating;
        private readonly ICoachService coachService;
        private readonly INavigationService navigationService;
        private readonly IDialogService dialogService;

        public AddRating Rating
        {
            get => rating;
            set => SetProperty(ref rating, value);
        }

        public IRelayCommand RateCommand { get; }

        public RateCoachViewModel(ICoachService mealPlanService, INavigationService navigationService, IDialogService dialogService)
        {
            Rating = new AddRating { Value = 1 };

            this.coachService = mealPlanService;
            this.navigationService = navigationService;
            this.dialogService = dialogService;
            RateCommand = new AsyncRelayCommand(Rate);
        }

        private async Task Rate()
        {
            if (await dialogService.DisplayMessageAsync("Confirmation", $"Are you sure you want to rate your Coach with \"{rating.Value}\"?", "Yes", "No"))
            {
                try
                {
                    await LoadingIndicator.Show("Adding Rating...");
                    await coachService.RateCoachAsync(rating);
                    await LoadingIndicator.Hide();
                    WeakReferenceMessenger.Default.Send(new UpdateCoachMessage(), 1);
                    WeakReferenceMessenger.Default.Send(new UpdateCoachListMessage(), 1);

                    await dialogService.DisplayMessageAsync("Result", "Coach Rated.");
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
