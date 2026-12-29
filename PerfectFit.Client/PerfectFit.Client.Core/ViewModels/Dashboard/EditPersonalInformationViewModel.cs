using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Features.Account;
using PerfectFit.Client.Core.Models;
using PerfectFit.Client.Core.Models.Requests;
using PerfectFit.Client.Core.Models.Responses.Accounts;

namespace PerfectFit.Client.Core.ViewModels.Dashboard;

public sealed partial class EditPersonalInformationViewModel : ViewModelBase, INavigationAware<PersonalInformation>
{
    [ObservableProperty]
    public partial string FullName { get; set; } = string.Empty;

    [ObservableProperty]
    public partial GenderOption SelectedGender { get; set; }

    [ObservableProperty]
    public partial DateTime BirthDate { get; set; } = DateTime.Today.AddYears(-20);

    public IReadOnlyList<GenderOption> GenderList { get; } =
    [
        new GenderOption("Male", 'M'),
        new GenderOption("Female", 'F')
    ];

    public EditPersonalInformationViewModel(ISender sender, INavigationService navigation, INotifier notifier, ILoadingService loading) : base(sender, navigation, notifier, loading)
    {
        SelectedGender = GenderList[0];
    }

    Task INavigationAware<PersonalInformation>.OnNavigatedToAsync(PersonalInformation parameter, CancellationToken _)
    {
        FullName = parameter.FullName;
        BirthDate = parameter.BirthDate == default ? DateTime.Today.AddYears(-20) : parameter.BirthDate;
        SelectedGender = GenderList.FirstOrDefault(g => char.ToUpperInvariant(g.Code) == char.ToUpperInvariant(parameter.Gender)) ?? GenderList[0];

        return Task.CompletedTask;
    }

    [RelayCommand]
    private async Task SaveChangesAsync()
    {
        var request = new UpdatePersonalInformation
        {
            FullName = FullName.Trim(),
            Gender = SelectedGender?.Code ?? 'M',
            BirthDate = BirthDate
        };

        var ok = await ExecuteSafeAsync(
            async () =>
            {
                await Sender.Send(new UpdatePersonalInfoCommand(request));
            },
            loadingMessage: "Updating Personal Info...");

        if (ok)
        {
            await Notifier.ShowAsync("Personal information updated.", NotifierKind.Success);
            await Navigation.PopAsync();
        }
    }
}
