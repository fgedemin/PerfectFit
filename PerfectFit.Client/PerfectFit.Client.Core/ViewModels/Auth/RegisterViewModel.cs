using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Features.Auth;
using PerfectFit.Client.Core.Models;
using PerfectFit.Client.Core.Models.Requests;

namespace PerfectFit.Client.Core.ViewModels.Auth;

public sealed partial class RegisterViewModel : ViewModelBase
{
    [ObservableProperty]
    public partial string EmailAddress { get; set; }

    [ObservableProperty]
    public partial string Password { get; set; }

    [ObservableProperty]
    public partial string ConfirmPassword { get; set; }

    [ObservableProperty]
    public partial string FullName { get; set; }

    [ObservableProperty]
    public partial GenderOption SelectedGender { get; set; }

    [ObservableProperty]
    public partial DateTime BirthDate { get; set; } = DateTime.Today.AddYears(-20);

    public IReadOnlyList<GenderOption> GenderList { get; } =
    [
        new GenderOption("Male", 'M'),
        new GenderOption("Female", 'F')
    ];

    public RegisterViewModel(ISender sender, INavigationService navigation, INotifier notifier, ILoadingService loading) : base(sender, navigation, notifier, loading)
    {
        SelectedGender = GenderList[0];
        EmailAddress = string.Empty;
        Password = string.Empty;
        ConfirmPassword = string.Empty;
        FullName = string.Empty;
    }

    [RelayCommand]
    private async Task RegisterAsync()
    {
        var request = new RegisterAccount
        {
            EmailAddress = EmailAddress.Trim(),
            Password = Password,
            ConfirmPassword = ConfirmPassword,
            FullName = FullName.Trim(),
            Gender = SelectedGender?.Code ?? 'M',
            BirthDate = BirthDate
        };

        var ok = await ExecuteSafeAsync(
            async () =>
            {
                await Sender.Send(new RegisterCommand(request));
            },
            loadingMessage: "Registering Account...");

        if (ok)
        {
            await Notifier.ShowAsync("Account registered! You can now sign in.", NotifierKind.Success);
            await Navigation.PopAsync();
        }
    }

    [RelayCommand]
    private Task GoBackAsync()
    {
        return Navigation.PopAsync();
    }
}
