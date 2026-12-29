using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Features.Coaches;

namespace PerfectFit.Client.Core.ViewModels.Coaches;

public sealed partial class RateCoachViewModel(ISender sender, INavigationService navigation, INotifier notifier, ILoadingService loading) : ViewModelBase(sender, navigation, notifier, loading)
{
    [ObservableProperty]
    public partial int RatingValue { get; set; } = 5;

    [RelayCommand]
    private async Task RateAsync()
    {
        var value = Math.Clamp(RatingValue, 1, 5);

        var ok = await ExecuteSafeAsync(
            async () =>
            {
                await Sender.Send(new RateCoachCommand(value));
            },
            loadingMessage: "Submitting Rating...");

        if (ok)
        {
            await Notifier.ShowAsync("Coach rating submitted.", NotifierKind.Success);
            await Navigation.PopAsync();
        }
    }
}
