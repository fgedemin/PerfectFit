using Microsoft.Toolkit.Mvvm.ComponentModel;
using Microsoft.Toolkit.Mvvm.Input;
using Microsoft.Toolkit.Mvvm.Messaging;
using PerfectFit.UI.Contracts.Services;
using PerfectFit.UI.Models.Requests;
using PerfectFit.UI.Utility;
using System;
using System.Collections.Generic;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.UI.ViewModels
{
    public class ChangePasswordViewModel : ObservableObject
    {
        private readonly UpdatePassword password;
        private readonly IAccountService accountService;
        private readonly INavigationService navigationService;
        private readonly IDialogService dialogService;

        public string CurrentPassword
        {
            get => password.OldPassword;
            set => SetProperty(password.OldPassword, value, password, (e, v) => e.OldPassword = v);
        }

        public string NewPassword
        {
            get => password.NewPassword;
            set => SetProperty(password.NewPassword, value, password, (e, v) => e.NewPassword = v);
        }

        public string ConfirmPassword
        {
            get => password.ConfirmPassword;
            set => SetProperty(password.ConfirmPassword, value, password, (e, v) => e.ConfirmPassword = v);
        }

        public IRelayCommand SaveChangesCommand { get; }

        public ChangePasswordViewModel(IAccountService accountService, INavigationService navigationService, IDialogService dialogService)
        {
            this.accountService = accountService;
            this.navigationService = navigationService;
            this.dialogService = dialogService;

            password = new UpdatePassword();

            SaveChangesCommand = new AsyncRelayCommand(SaveChanges);
        }

        private async Task SaveChanges()
        {
            try
            {
                await LoadingIndicator.Show("Updating Password...");
                await accountService.UpdatePasswordAsync(password);
                await LoadingIndicator.Hide();

                await dialogService.DisplayMessageAsync("Result", "Password Updated.");
                await navigationService.GoBackAsync();
            }
            catch (HttpRequestExceptionEx ex)
            {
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
