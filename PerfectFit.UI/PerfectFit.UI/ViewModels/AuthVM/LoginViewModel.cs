using Microsoft.Toolkit.Mvvm.ComponentModel;
using Microsoft.Toolkit.Mvvm.Input;
using MonkeyCache.LiteDB;
using PerfectFit.UI.Contracts.Services;
using PerfectFit.UI.Helpers;
using PerfectFit.UI.Models.Requests;
using PerfectFit.UI.Utility;
using PerfectFit.UI.Views;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;
using Xamarin.CommunityToolkit.UI.Views;
using Xamarin.Forms;

namespace PerfectFit.UI.ViewModels
{
    public class LoginViewModel : ObservableObject
    {
        private readonly INavigationService navigationService;
        private readonly IDialogService dialogService;
        private readonly IAuthService authService;
        private readonly LoginAccount login;
        private LayoutState currentState;

        public LayoutState CurrentState
        {
            get => currentState;
            set => SetProperty(ref currentState, value);
        }

        public string EmailAddress
        {
            get => login.EmailAddress;
            set => SetProperty(login.EmailAddress, value, login, (e, v) => e.EmailAddress = v);
        }

        public string Password
        {
            get => login.Password;
            set => SetProperty(login.Password, value, login, (e, v) => e.Password = v);
        }

        public IRelayCommand LoginCommand { get; }
        public IRelayCommand RegisterCommand { get; }
        public IRelayCommand AuthenticatedOnAppearingCommand { get; }

        public LoginViewModel(INavigationService navigationService, IAuthService authService, IDialogService dialogService)
        {
            this.dialogService = dialogService;
            this.authService = authService;
            this.navigationService = navigationService;

            login = new LoginAccount();
            LoginCommand = new AsyncRelayCommand(AuthenticateAccount);
            RegisterCommand = new AsyncRelayCommand(NavigateToRegister);
            AuthenticatedOnAppearingCommand = new AsyncRelayCommand(ValidateLoginCredentials);
        }

        private async Task ValidateLoginCredentials()
        {
            try
            {
                CurrentState = LayoutState.Loading;

                await authService.VerifyAsync();
                await navigationService.NavigateToRootAsync($"//{nameof(DashboardPage)}");
            }
            catch
            {
                CurrentState = LayoutState.None;
                Barrel.Current.EmptyAll();
            }
        }

        private async Task AuthenticateAccount()
        {
            try
            {
                await LoadingIndicator.Show("Logging In...");
                await authService.LoginAsync(login);
                await LoadingIndicator.Hide();

                await ValidateLoginCredentials();
            }
            catch(HttpRequestExceptionEx ex)
            {
                await LoadingIndicator.Hide();
                await dialogService.DisplayMessageAsync($"Error {(int)ex.StatusCode}", ex.Message);
            }
            catch (OperationCanceledException) { }
            catch
            {
                await LoadingIndicator.Hide();
                await dialogService.DisplayMessageAsync("Error", "An unknown error occured.");
            }
        }

        private async Task NavigateToRegister()
        {
            await Shell.Current.GoToAsync(nameof(RegisterPage));
        }
    }
}
