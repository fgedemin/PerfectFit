using Microsoft.Toolkit.Mvvm.ComponentModel;
using Microsoft.Toolkit.Mvvm.Input;
using Microsoft.Toolkit.Mvvm.Messaging;
using PerfectFit.UI.Contracts.Services;
using PerfectFit.UI.Messages;
using PerfectFit.UI.Models.Responses.Coaches;
using PerfectFit.UI.Views.CoachV;
using System;
using System.Collections.Generic;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.UI.ViewModels.CoachVM
{
    public class SelectedCoachMiniViewModel : ObservableObject
    {
        private readonly INavigationService navigationService;
        private Coach selectedCoach;
        private bool hasData;

        public Coach SelectedCoach
        {
            get => selectedCoach;
            set => SetProperty(ref selectedCoach, value);
        }

        public bool HasData
        {
            get => hasData;
            set => SetProperty(ref hasData, value);
        }

        public IRelayCommand ViewSelectedCoachCommand { get; }

        public SelectedCoachMiniViewModel(INavigationService navigationService)
        {
            this.navigationService = navigationService;

            ViewSelectedCoachCommand = new AsyncRelayCommand(ViewSelectedCoach);

            WeakReferenceMessenger.Default.Register<SelectedCoachMiniViewModel, CoachMessage, int>(this, 1, (r, v) => r.GetSelectedCoach(v));
        }

        private async Task ViewSelectedCoach()
        {
            await navigationService.NavigateAsync(nameof(SelectedCoachDetailsPage));
            WeakReferenceMessenger.Default.Send(new CoachMessage(SelectedCoach), 2);
        }

        public void GetSelectedCoach(CoachMessage message)
        {
            SelectedCoach = message.Value;
            HasData = SelectedCoach != null;
        }
    }
}
