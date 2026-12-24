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
using System.Collections.ObjectModel;
using System.Net;
using System.Text;
using System.Threading.Tasks;
using Xamarin.CommunityToolkit.UI.Views;

namespace PerfectFit.UI.ViewModels
{
    public class CoachViewModel : ObservableObject
    {
        private ObservableCollection<Coach> coaches;
        private Coach selectedCoach;

        private LayoutState currentState;
        private readonly INavigationService navigationService;
        private readonly ICoachService coachService;
        private readonly IDialogService dialogService;

        public ObservableCollection<Coach> Coaches
        {
            get => coaches;
            set => SetProperty(ref coaches, value);
        }

        public Coach SelectedCoach
        {
            get => selectedCoach;
            set => SetProperty(ref selectedCoach, value);
        }

        public LayoutState CurrentState
        {
            get => currentState;
            set => SetProperty(ref currentState, value);
        }

        public IRelayCommand LoadCoachesCommand { get; }
        public IRelayCommand ViewCoachDetailsCommand { get; }

        public CoachViewModel(INavigationService navigationService, ICoachService coachService, IDialogService dialogService)
        {
            Coaches = new ObservableCollection<Coach>();
            SelectedCoach = new Coach();
            CurrentState = LayoutState.None;

            this.navigationService = navigationService;
            this.coachService = coachService;
            this.dialogService = dialogService;

            LoadCoachesCommand = new AsyncRelayCommand(LoadCoaches);
            ViewCoachDetailsCommand = new AsyncRelayCommand<Coach>(ViewCoachDetails);

            WeakReferenceMessenger.Default.Register<CoachViewModel, UpdateCoachListMessage, int>(this, 1, async (r, v) => await r.UpdateCoachList());
        }

        private async Task ViewCoachDetails(Coach coach)
        {
            await navigationService.NavigateAsync(nameof(CoachDetailsPage));
            WeakReferenceMessenger.Default.Send(new CoachMessage(coach), 2);
            WeakReferenceMessenger.Default.Send(new CoachMessage(coach), 3);
            WeakReferenceMessenger.Default.Send(new EntityIDMessage(SelectedCoach?.CoachID), 200);
        }

        private async Task LoadCoaches()
        {
            try
            {
                CurrentState = LayoutState.Loading;

                var list = await coachService.GetAllCoachesAsync();
                SelectedCoach = await coachService.GetSelectedCoachAsync();
                Coaches = list != null ? new ObservableCollection<Coach>(list) : new ObservableCollection<Coach>();

                WeakReferenceMessenger.Default.Send(new CoachMessage(SelectedCoach), 1);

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

        private async Task UpdateCoachList()
        {
            try
            {
                CurrentState = LayoutState.Loading;

                var list = await coachService.GetAllCoachesAsync(true);
                Coaches = new ObservableCollection<Coach>(list);
                SelectedCoach = await coachService.GetSelectedCoachAsync(true);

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
