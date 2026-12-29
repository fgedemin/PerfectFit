using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Features.Account;
using PerfectFit.Client.Core.Models.Requests;

namespace PerfectFit.Client.Core.ViewModels.Account;

public sealed partial class ChangePasswordViewModel(ISender sender, INavigationService navigation, INotifier notifier, ILoadingService loading) : ViewModelBase(sender, navigation, notifier, loading)
{
    [ObservableProperty]
    public partial string CurrentPassword { get; set; }

    [ObservableProperty]
    public partial string NewPassword { get; set; }

    [ObservableProperty]
    public partial string ConfirmPassword { get; set; }

    [RelayCommand]
    private async Task SaveChangesAsync()
    {
        var request = new UpdatePassword
        {
            OldPassword = CurrentPassword,
            NewPassword = NewPassword,
            ConfirmPassword = ConfirmPassword
        };

        var ok = await ExecuteSafeAsync(
            async () =>
            {
                await Sender.Send(new UpdatePasswordCommand(request));
            },
            loadingMessage: "Updating Password...");

        if (ok)
        {
            await Notifier.ShowAsync("Password updated.", NotifierKind.Success);
            await Navigation.PopAsync();
        }
    }
}
