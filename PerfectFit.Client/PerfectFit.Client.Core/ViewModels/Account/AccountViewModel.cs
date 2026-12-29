using CommunityToolkit.Mvvm.Input;
using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Features.Auth;

namespace PerfectFit.Client.Core.ViewModels.Account;

public sealed partial class AccountViewModel(ISender sender, INavigationService navigation, INotifier notifier, ILoadingService loading) : ViewModelBase(sender, navigation, notifier, loading)
{
    [RelayCommand]
    private Task ChangePasswordAsync()
    {
        return Navigation.PushAsync<ChangePasswordViewModel>();
    }

    [RelayCommand]
    private async Task LogoutAsync()
    {
        var ok = await ExecuteSafeAsync(
            async () =>
            {
                await Sender.Send(new LogoutCommand());
            },
            loadingMessage: "Logging out...");

        if (ok)
        {
            await Navigation.NavigateToRouteAsync("//LoginPage");
        }
    }
}
