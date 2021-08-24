using Microsoft.Toolkit.Mvvm.ComponentModel;
using Microsoft.Toolkit.Mvvm.Input;
using PerfectFit.UI.Contracts.Services;
using PerfectFit.UI.Logic.Contracts.Services;
using PerfectFit.UI.Logic.Models;
using PerfectFit.UI.Views;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Xamarin.Forms;

namespace PerfectFit.UI.ViewModels
{
    public class LoginViewModel : ObservableObject
    {
        private readonly INavigationService navigationService;
        private readonly IAuthService authService;
        private readonly LoginAccount login;
        private bool rememberCredentials;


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

        public bool RememberCredentials
        {
            get => rememberCredentials;
            set => SetProperty(ref rememberCredentials, value);
        }

        public IRelayCommand LoginCommand { get; }
        public IRelayCommand RegisterCommand { get; }

        public LoginViewModel(INavigationService navigationService, IAuthService authService)
        {
            this.authService = authService;
            this.navigationService = navigationService;

            login = new LoginAccount();
            LoginCommand = new AsyncRelayCommand(AuthenticateAccount);
            RegisterCommand = new RelayCommand(NavigateToRegister);
        }

        private async Task AuthenticateAccount()
        {
            await authService.LoginAsync(login);

            bool isAuthenticated = false;
            if (isAuthenticated)
            await navigationService.NavigateToRootAsync($"//{nameof(DashboardPage)}");
        }

        private void NavigateToRegister()
        {
            Shell.Current.GoToAsync(nameof(RegisterPage));
        }
    }
}
