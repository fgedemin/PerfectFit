using Microsoft.Toolkit.Mvvm.ComponentModel;
using Microsoft.Toolkit.Mvvm.Input;
using Microsoft.Toolkit.Mvvm.Messaging;
using PerfectFit.UI.Contracts.Services;
using PerfectFit.UI.Messages;
using PerfectFit.UI.Models.Responses.Accounts;
using PerfectFit.UI.Views;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.UI.ViewModels
{
    public class AnthropometryViewModel : ObservableObject
    {
        private readonly INavigationService navigationService;
        private List<Anthropometry> anthropometryList;
        private Anthropometry latestRecord;
        private bool hasData;

        public bool HasData
        {
            get => hasData;
            set => SetProperty(ref hasData, value);
        }

        public Anthropometry LatestRecord
        {
            get => latestRecord;
            set => SetProperty(ref latestRecord, value);
        }

        public IRelayCommand RecordBmiCommand { get; }
        public IRelayCommand ViewRecordsCommand { get; }

        public AnthropometryViewModel(INavigationService navigationService)
        {
            this.navigationService = navigationService;

            HasData = false;
            anthropometryList = new List<Anthropometry>();
            latestRecord = new Anthropometry();

            RecordBmiCommand = new AsyncRelayCommand(RecordBMI);
            ViewRecordsCommand = new AsyncRelayCommand(ViewRecords);

            WeakReferenceMessenger.Default.Register<AnthropometryViewModel, AnthropometryMessage, int>(this, 1, (r, v) => r.GetLatestAnthropometry(v));
        }

        public async Task RecordBMI()
        {
            await navigationService.NavigateAsync(nameof(RecordBmiPage));
        }

        public async Task ViewRecords()
        {
            await navigationService.NavigateAsync(nameof(BmiPage));
            WeakReferenceMessenger.Default.Send(new AnthropometryMessage(anthropometryList), 2);
        }

        private void GetLatestAnthropometry(AnthropometryMessage message)
        {
            anthropometryList = message.Value;
            HasData = false;

            if (anthropometryList.Any())
            {
                HasData = true;
                LatestRecord = anthropometryList.OrderByDescending(e => e.DateRecorded).FirstOrDefault();
            }
        }
    }
}
