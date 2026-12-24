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

namespace PerfectFit.UI.ViewModels
{
    public class RecordBmiViewModel : ObservableObject
    {
        private readonly AddAnthropometry anthropometry;
        private readonly INavigationService navigationService;
        private readonly IAccountService accountService;
        private readonly IDialogService dialogService;

        public float Height
        {
            get => anthropometry.Height;
            set => SetProperty(anthropometry.Height, value, anthropometry, (e, v) => e.Height = v);
        }

        public float Weight
        {
            get => anthropometry.Weight;
            set => SetProperty(anthropometry.Weight, value, anthropometry, (e, v) => e.Weight = v);
        }

        public IRelayCommand InitializeCommand { get; }
        public IRelayCommand RecordCommand { get; }

        public RecordBmiViewModel(INavigationService navigationService, IAccountService accountService, IDialogService dialogService)
        {
            this.navigationService = navigationService;
            this.accountService = accountService;
            this.dialogService = dialogService;

            anthropometry = new AddAnthropometry();
            RecordCommand = new AsyncRelayCommand(Record);
            InitializeCommand = new RelayCommand(LoadInitialInput);
        }

        private void LoadInitialInput()
        {
            Height = 0;
            Weight = 0;
        }

        private async Task Record()
        {
            try
            {
                await LoadingIndicator.Show("Adding BMI Record...");
                await accountService.AddAnthropometryAsync(anthropometry);
                await LoadingIndicator.Hide();
                WeakReferenceMessenger.Default.Send(new UpdateAccountMessage(), 1);


                await dialogService.DisplayMessageAsync("Result", "Record Added.");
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
