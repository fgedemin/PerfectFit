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
    public class RegisterViewModel : ObservableObject
    {
        private readonly RegisterAccountModel model;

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

        public string ConfirmPassword
        {
            get => model.ConfirmPassword;
            set => SetProperty(model.ConfirmPassword, value, model, (e, v) => e.ConfirmPassword = v);
        }

        public string FullName
        {
            get => model.FullName;
            set => SetProperty(model.FullName, value, model, (e, v) => e.FullName = v);
        }

        public char Gender
        {
            get => model.Gender;
            set => SetProperty(model.Gender, value, model, (e, v) => e.Gender = v);
        }

        public DateTime BirthDate
        {
            get => model.BirthDate;
            set => SetProperty(model.BirthDate, value, model, (e, v) => e.BirthDate = v);
        }

        public IRelayCommand GoBackCommand { get; }
        public IRelayCommand RegisterCommand { get; }

        public RegisterViewModel()
        {
            model = new();
        }
    }
}
