using Microsoft.Toolkit.Mvvm.ComponentModel;
using Microsoft.Toolkit.Mvvm.Input;
using Microsoft.Toolkit.Mvvm.Messaging;
using PerfectFit.UI.Contracts.Services;
using PerfectFit.UI.Messages;
using PerfectFit.UI.Models.Responses.Accounts;
using PerfectFit.UI.Views;
using System;
using System.Collections.Generic;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.UI.ViewModels
{
    public class PersonalInformationViewModel : ObservableObject
    {
        private readonly INavigationService navigationService;
        private PersonalInformation personalInformation;
        private string fullName;
        private string gender;
        private string birthDate;

        public string FullName
        {
            get => fullName;
            set => SetProperty(ref fullName, value);
        }
        public string Gender
        {
            get => gender;
            set => SetProperty(ref gender, value);
        }

        public string BirthDate
        {
            get => birthDate;
            set => SetProperty(ref birthDate, value);
        }

        public IRelayCommand EditPersonalInformationCommand { get; }

        public PersonalInformationViewModel(INavigationService navigationService)
        {
            this.navigationService = navigationService;

            EditPersonalInformationCommand = new AsyncRelayCommand(EditPersonalInformation);

            WeakReferenceMessenger.Default.Register<PersonalInformationViewModel, PersonalInformationMessage, int>(this, 1, (r, v) => r.GetPersonalInformation(v));
        }

        private void GetPersonalInformation(PersonalInformationMessage message)
        {
            personalInformation = message.Value;

            FullName = $"Hello, {message.Value.FullName}!";
            Gender = ConstructGender(message.Value.Gender);
            BirthDate = $"🎂 {message.Value.BirthDate:MM/dd/yyyy}";
        }

        private async Task EditPersonalInformation()
        {
            await navigationService.NavigateAsync(nameof(EditPersonalInformationPage));

            WeakReferenceMessenger.Default.Send(new PersonalInformationMessage(personalInformation), 2);
        }

        private string ConstructGender(char gender)
        {
            switch(gender)
            {
                case 'M':
                case 'm':
                    return "👨🏼 Male";
                case 'F':
                case 'f':
                    return "👩🏼 Female";
            }

            return "(n/a)";
        }
    }
}
