using Microsoft.Toolkit.Mvvm.ComponentModel;
using Microsoft.Toolkit.Mvvm.Input;
using PerfectFit.UI.Contracts.Services;
using PerfectFit.UI.Models;
using PerfectFit.UI.Models.Requests;
using PerfectFit.UI.Utility;
using PerfectFit.UI.Views;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using Xamarin.Forms;

namespace PerfectFit.UI.ViewModels
{
    public class RegisterViewModel : ObservableObject
    {
        private readonly INavigationService navigationService;
        private readonly IDialogService dialogService;
        private readonly IAuthService authService;

        private readonly RegisterAccount register;
        private Gender selectedGender;

        public string EmailAddress
        {
            get => register.EmailAddress;
            set => SetProperty(register.EmailAddress, value, register, (e, v) => e.EmailAddress = v);
        }

        public string Password
        {
            get => register.Password;
            set => SetProperty(register.Password, value, register, (e, v) => e.Password = v);
        }

        public string ConfirmPassword
        {
            get => register.ConfirmPassword;
            set => SetProperty(register.ConfirmPassword, value, register, (e, v) => e.ConfirmPassword = v);
        }

        public string FullName
        {
            get => register.FullName;
            set => SetProperty(register.FullName, value, register, (e, v) => e.FullName = v);
        }

        public char Gender
        {
            get => register.Gender;
            set => SetProperty(register.Gender, value, register, (e, v) => e.Gender = v);
        }

        public Gender SelectedGender
        {
            get => selectedGender;
            set
            {
                SetProperty(ref selectedGender, value);
                SetProperty(register.Gender, value.Code, register, (e, v) => e.Gender = v);
            }
        }

        public DateTime BirthDate
        {
            get => register.BirthDate;
            set => SetProperty(register.BirthDate, value, register, (e, v) => e.BirthDate = v);
        }

        public List<Gender> GenderList { get; }

        public IRelayCommand GoBackCommand { get; }
        public IRelayCommand RegisterCommand { get; }

        public RegisterViewModel(IAuthService authService, IDialogService dialogService, INavigationService navigationService)
        {
            this.authService = authService;
            this.dialogService = dialogService;
            this.navigationService = navigationService;

            register = new RegisterAccount();
            GenderList = new List<Gender>
            {
                new Gender { Name = "Male", Code = 'M' },
                new Gender { Name = "Female", Code = 'F' }
            };
            SelectedGender = GenderList.First();
            BirthDate = DateTime.Now.AddDays(-1);

            RegisterCommand = new AsyncRelayCommand(Register);
        }

        private async Task Register()
        {
            try
            {
                await LoadingIndicator.Show("Registering Account...");
                await authService.RegisterAsync(register);
                await LoadingIndicator.Hide();

                await dialogService.DisplayMessageAsync("Register Account", "Account registered successfully!");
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
