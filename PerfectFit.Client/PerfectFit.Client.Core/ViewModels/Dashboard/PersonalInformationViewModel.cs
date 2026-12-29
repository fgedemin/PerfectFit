using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Models.Responses.Accounts;

namespace PerfectFit.Client.Core.ViewModels.Dashboard;

public sealed partial class PersonalInformationViewModel(INavigationService navigation) : ObservableObject
{
    private PersonalInformation personalInformation = new();

    [ObservableProperty]
    public partial string FullName { get; set; } = "Hello!";

    [ObservableProperty]
    public partial string BirthDate { get; set; } = string.Empty;

    public void SetPersonalInformation(PersonalInformation? info)
    {
        personalInformation = info ?? new PersonalInformation();
        FullName = string.IsNullOrWhiteSpace(personalInformation.FullName) ? "Hello!" : $"Hello, {personalInformation.FullName}!";
        BirthDate = personalInformation.BirthDate == default ? string.Empty : personalInformation.BirthDate.ToString("MMM d, yyyy");
    }

    [RelayCommand]
    private Task EditPersonalInformationAsync()
    {
        return navigation.PushAsync<EditPersonalInformationViewModel, PersonalInformation>(personalInformation);
    }
}
