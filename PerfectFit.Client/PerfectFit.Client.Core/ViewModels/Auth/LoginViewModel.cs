using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Features.Auth;

namespace PerfectFit.Client.Core.ViewModels.Auth;

public sealed partial class LoginViewModel(ISender sender, INavigationService navigation, INotifier notifier, ILoadingService loading) : ViewModelBase(sender, navigation, notifier, loading), INavigationAware
{
    [ObservableProperty]
    public partial string EmailAddress { get; set; }

    [ObservableProperty]
    public partial string Password { get; set; }

    Task INavigationAware.OnNavigatedToAsync(CancellationToken _)
    {
        return AuthenticatedOnAppearingCommand.ExecuteAsync(null);
    }

    [RelayCommand]
    private async Task AuthenticatedOnAppearingAsync()
    {
        try
        {
            CurrentState = ViewLoadState.Loading;

            var isValid = await Sender.Send(new VerifySessionQuery());

            if (isValid)
            {
                CurrentState = ViewLoadState.Success;
                await Navigation.NavigateToRouteAsync("//DashboardPage");
                return;
            }
        }
        catch
        {

        }

        CurrentState = ViewLoadState.None;
    }

    [RelayCommand]
    private async Task LoginAsync()
    {
        if (string.IsNullOrWhiteSpace(EmailAddress) || string.IsNullOrWhiteSpace(Password))
        {
            await Notifier.ShowAsync("Please enter your email address and password.", NotifierKind.Error);
            return;
        }

        var ok = await ExecuteSafeAsync(
            async () =>
            {
                await Sender.Send(new LoginCommand(EmailAddress.Trim(), Password));
            },
            loadingMessage: "Loggin In...");

        if (ok)
        {
            Password = string.Empty;
            await Navigation.NavigateToRouteAsync("//DashboardPage");
        }
    }

    [RelayCommand]
    private Task RegisterAsync()
    {
        return Navigation.PushAsync<RegisterViewModel>();
    }
}
