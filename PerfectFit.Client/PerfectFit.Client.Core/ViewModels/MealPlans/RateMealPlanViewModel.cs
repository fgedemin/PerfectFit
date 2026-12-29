using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Features.MealPlans;

namespace PerfectFit.Client.Core.ViewModels.MealPlans;

public sealed partial class RateMealPlanViewModel(ISender sender, INavigationService navigation, INotifier notifier, ILoadingService loading) : ViewModelBase(sender, navigation, notifier, loading)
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
                await Sender.Send(new RateMealPlanCommand(value));
            },
            loadingMessage: "Submitting Rating...");

        if (ok)
        {
            await Notifier.ShowAsync("Meal plan rating submitted.", NotifierKind.Success);
            await Navigation.PopAsync();
        }
    }
}
