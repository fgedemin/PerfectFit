using Microsoft.Toolkit.Mvvm.ComponentModel;
using Microsoft.Toolkit.Mvvm.Input;
using Microsoft.Toolkit.Mvvm.Messaging;
using PerfectFit.UI.Contracts.Services;
using PerfectFit.UI.Messages;
using PerfectFit.UI.Models;
using PerfectFit.UI.Models.Requests;
using PerfectFit.UI.Models.Responses.Accounts;
using PerfectFit.UI.Utility;
using PerfectFit.UI.Views;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.UI.ViewModels
{
    public class EditPersonalInformationViewModel : ObservableObject
    {
        private readonly IAccountService accountService;
        private readonly INavigationService navigationService;
        private readonly IDialogService dialogService;
        private readonly UpdatePersonalInformation personalInformation;
        private Gender selectedGender;

        public string FullName
        {
            get => personalInformation.FullName;
            set => SetProperty(personalInformation.FullName, value, personalInformation, (e, v) => e.FullName = v);
        }

        public Gender SelectedGender
        {
            get => selectedGender;
            set
            {
                SetProperty(ref selectedGender, value);
                personalInformation.Gender = value.Code;
            }
        }

        public List<Gender> GenderList { get; }

        public DateTime BirthDate
        {
            get => personalInformation.BirthDate;
            set => SetProperty(personalInformation.BirthDate, value, personalInformation, (e, v) => e.BirthDate = v);
        }

        public IRelayCommand SaveChangesCommand { get; }

        public EditPersonalInformationViewModel(IAccountService accountService, IDialogService dialogService, INavigationService navigationService)
        {
            this.dialogService = dialogService;
            this.navigationService = navigationService;
            this.accountService = accountService;

            personalInformation = new UpdatePersonalInformation();

            GenderList = new List<Gender>
            {
                new Gender { Code = 'M', Name = "Male"},
                new Gender { Code = 'F', Name = "Female"}
            };

            SelectedGender = GenderList.First();

            SaveChangesCommand = new AsyncRelayCommand(SaveChanges);

            WeakReferenceMessenger.Default.Register<EditPersonalInformationViewModel, PersonalInformationMessage, int>(this, 2, (r, v) => r.GetPersonalInformation(v));
        }

        private void GetPersonalInformation(PersonalInformationMessage message)
        {
            personalInformation.FullName = message.Value.FullName;
            personalInformation.BirthDate = message.Value.BirthDate;

            SelectedGender = GenderList.First(e => e.Code == message.Value.Gender);

            OnPropertyChanged(nameof(FullName));
            OnPropertyChanged(nameof(SelectedGender));
            OnPropertyChanged(nameof(BirthDate));
        }

        private async Task SaveChanges()
        {
            try
            {
                await LoadingIndicator.Show("Updating Personal Information...");
                await accountService.UpdatePersonalInformationAsync(personalInformation);
                await LoadingIndicator.Hide();
                WeakReferenceMessenger.Default.Send(new UpdateAccountMessage(), 1);


                await dialogService.DisplayMessageAsync("Result", "Personal Info Updated.");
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
