using Microsoft.Toolkit.Mvvm.ComponentModel;
using Microsoft.Toolkit.Mvvm.Input;
using MonkeyCache.LiteDB;
using PerfectFit.UI.Contracts.Services;
using PerfectFit.UI.Utility;
using PerfectFit.UI.Views;
using System;
using System.Collections.Generic;
using System.Net;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.UI.ViewModels
{
    public class AccountViewModel : ObservableObject
    {
        private readonly IAuthService authService;
        private readonly INavigationService navigationService;
        private readonly IDialogService dialogService;

        public IRelayCommand LogoutCommand { get; }
        public IRelayCommand ChangePasswordCommand { get; }

        public AccountViewModel(IAuthService authService, INavigationService navigationService, IDialogService dialogService)
        {
            this.authService = authService;
            this.navigationService = navigationService;
            this.dialogService = dialogService;

            LogoutCommand = new AsyncRelayCommand(Logout);
            ChangePasswordCommand = new AsyncRelayCommand(ChangePassword);
        }

        private async Task ChangePassword()
        {
            await navigationService.NavigateAsync(nameof(ChangePasswordPage));
        }

        private async Task Logout()
        {
            try
            {
                await LoadingIndicator.Show("Logging out...");
                await authService.LogoutAsync();

                Barrel.Current.EmptyAll();
                await navigationService.NavigateToRootAsync($"//{nameof(LoginPage)}");
                await LoadingIndicator.Hide();
            }
            catch (HttpRequestExceptionEx ex)
            {
                await LoadingIndicator.Hide();

                if (ex.StatusCode == HttpStatusCode.Unauthorized)
                {
                    await dialogService.DisplayMessageAsync("Unauthorized", ex.Message);
                    await navigationService.NavigateToRootAsync(nameof(LoginPage));
                    return;
                }
                
                await dialogService.DisplayMessageAsync($"Error {(int)ex.StatusCode}", ex.Message);
            }
            catch (OperationCanceledException) { }
            catch
            {
                await LoadingIndicator.Hide();
                await dialogService.DisplayMessageAsync("Error", "An unknown error occured.");
            }
            
        }
    }
}
