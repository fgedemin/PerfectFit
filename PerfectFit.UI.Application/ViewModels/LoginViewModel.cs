using Microsoft.Toolkit.Mvvm.ComponentModel;
using Microsoft.Toolkit.Mvvm.Input;
using PerfectFit.UI.Application.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.UI.Application.ViewModels
{
    public class LoginViewModel : ObservableObject
    {
        private readonly LoginAccountModel model;
        private bool rememberCredentials;


        public string EmailAddress
        {
            get => model.EmailAddress;
            set => SetProperty(model.EmailAddress, value, model, (e, v) => e.EmailAddress = v);
        }

        public string Password
        {
            get => model.Password;
            set => SetProperty(model.Password, value, model, (e, v) => e.Password = v);
        }

        public bool RememberCredentials
        {
            get => rememberCredentials;
            set => SetProperty(ref rememberCredentials, value);
        }

        public IRelayCommand LoginCommand { get; }
        public IRelayCommand RegisterCommand { get; }

        public LoginViewModel()
        {
            model = new();
        }


    }
}
