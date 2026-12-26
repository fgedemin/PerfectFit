using CommunityToolkit.Mvvm.Input;
using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Features.Coaches;
using PerfectFit.Client.Core.Models.Responses.Coaches;

namespace PerfectFit.Client.Core.ViewModels.Coaches;

public sealed partial class SelectedCoachDetailsViewModel(ISender sender, INavigationService navigation, INotifier notifier, ILoadingService loading, CoachDetailsControlViewModel details) : ViewModelBase(sender, navigation, notifier, loading), INavigationAware<Coach>, INavigationAware
{
    public CoachDetailsControlViewModel Details { get; } = details;

    Task INavigationAware<Coach>.OnNavigatedToAsync(Coach parameter, CancellationToken ct)
    {
        Details.SetCoach(parameter);
        return Task.CompletedTask;
    }

    async Task INavigationAware.OnNavigatedToAsync(CancellationToken ct)
    {
        await ExecuteSafeAsync(
            async () =>
            {
                var fresh = await Sender.Send(new GetSelectedCoachQuery(), ct);
                if (fresh is not null)
                {
                    Details.SetCoach(fresh);
                }
            },
            showOverlay: false);
    }

    [RelayCommand]
    private Task RateCoachAsync()
    {
        return Navigation.PushAsync<RateCoachViewModel>();
    }

    [RelayCommand]
    private async Task RemoveCoachAsync()
    {
        var ok = await ExecuteSafeAsync(
            async () =>
            {
                await Sender.Send(new RemoveCoachCommand());
            },
            loadingMessage: "Removing Coach...");

        if (ok)
        {
            await Notifier.ShowAsync("Coach removed from your account.", NotifierKind.Success);
            await Navigation.PopAsync();
        }
    }
}
