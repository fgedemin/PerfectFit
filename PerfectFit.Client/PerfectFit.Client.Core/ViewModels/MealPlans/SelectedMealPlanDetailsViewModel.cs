using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Features.MealPlans;
using PerfectFit.Client.Core.Models.Responses.MealPlans;

namespace PerfectFit.Client.Core.ViewModels.MealPlans;

public sealed partial class SelectedMealPlanDetailsViewModel(ISender sender, INavigationService navigation, INotifier notifier, ILoadingService loading, MealPlanDetailsControlViewModel details) : ViewModelBase(sender, navigation, notifier, loading), INavigationAware<MealPlan>, INavigationAware
{
    [ObservableProperty]
    public partial MealPlan MealPlan { get; set; }

    public MealPlanDetailsControlViewModel Details { get; } = details;

    Task INavigationAware<MealPlan>.OnNavigatedToAsync(MealPlan parameter, CancellationToken _)
    {
        MealPlan = parameter;
        Details.SetMealPlan(parameter);

        return Task.CompletedTask;
    }

    public async Task OnNavigatedToAsync(CancellationToken ct = default)
    {
        await ExecuteSafeAsync(
            async () =>
            {
                var fresh = await Sender.Send(new GetSelectedMealPlanQuery(), ct);
                if (fresh is not null)
                {
                    MealPlan = fresh;
                    Details.SetMealPlan(fresh);
                }
            },
            showOverlay: false);
    }

    [RelayCommand]
    private Task RateMealPlanAsync()
    {
        return Navigation.PushAsync<RateMealPlanViewModel>();
    }

    [RelayCommand]
    private async Task RemoveMealPlanAsync()
    {
        var ok = await ExecuteSafeAsync(
            async () =>
            {
                await Sender.Send(new RemoveMealPlanCommand());
            },
            loadingMessage: "Removing Meal Plan...");

        if (ok)
        {
            await Notifier.ShowAsync("Meal plan removed.", NotifierKind.Success);
            await Navigation.PopAsync();
        }
    }
}
