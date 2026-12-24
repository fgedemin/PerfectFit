using Microsoft.Toolkit.Mvvm.ComponentModel;
using Microsoft.Toolkit.Mvvm.Input;
using Microsoft.Toolkit.Mvvm.Messaging;
using PerfectFit.UI.Contracts.Services;
using PerfectFit.UI.Messages;
using PerfectFit.UI.Models.Responses.Accounts;
using PerfectFit.UI.Utility;
using PerfectFit.UI.Views;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.Linq;
using System.Net;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.UI.ViewModels
{
    public class AnthropometriesViewModel : ObservableObject
    {
        private ObservableCollection<Anthropometry> anthropometryList;
        private readonly IAccountService accountService;
        private readonly IDialogService dialogService;
        private readonly INavigationService navigationService;

        public ObservableCollection<Anthropometry> AnthropometryList
        {
            get => anthropometryList;
            set => SetProperty(ref anthropometryList, value);
        }
        
        public IRelayCommand ClearAllRecordsCommand { get; }

        public AnthropometriesViewModel(IAccountService accountService, IDialogService dialogService, INavigationService navigationService)
        {
            AnthropometryList = new ObservableCollection<Anthropometry>();

            ClearAllRecordsCommand = new AsyncRelayCommand(ClearAllRecords);
            this.accountService = accountService;
            this.dialogService = dialogService;
            this.navigationService = navigationService;

            WeakReferenceMessenger.Default.Register<AnthropometriesViewModel, AnthropometryMessage, int>(this, 2, (r, v) => r.GetAnthropometries(v));
        }

        private void GetAnthropometries(AnthropometryMessage message)
        {
            AnthropometryList = new ObservableCollection<Anthropometry>(message.Value);
        }

        private async Task ClearAllRecords()
        {
            if (await dialogService.DisplayMessageAsync("Warning", "Are you sure you want to clear all records?", "Yes", "No"))
            {
                try
                {
                    await LoadingIndicator.Show("Clearing all records...");
                    await accountService.ClearAllAnthropometriesAsync();
                    await LoadingIndicator.Hide();
                    WeakReferenceMessenger.Default.Send(new UpdateAccountMessage(), 1);


                    await dialogService.DisplayMessageAsync("Result", "All records are cleared.");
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
