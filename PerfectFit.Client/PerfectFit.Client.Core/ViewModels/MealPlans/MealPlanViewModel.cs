using System.Collections.ObjectModel;
using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Features.MealPlans;
using PerfectFit.Client.Core.Models.Responses.MealPlans;

namespace PerfectFit.Client.Core.ViewModels.MealPlans;

public sealed partial class MealPlanViewModel(ISender sender, INavigationService navigation, INotifier notifier, ILoadingService loading, MealPlanMiniViewModel selectedMealPlanMini) : ViewModelBase(sender, navigation, notifier, loading), INavigationAware
{
    [ObservableProperty]
    public partial MealPlan? SelectedMealPlan { get; set; }

    [ObservableProperty]
    public partial ObservableCollection<MealPlan> MealPlanList { get; set; } = [];

    public MealPlanMiniViewModel SelectedMealPlanMini { get; } = selectedMealPlanMini;

    Task INavigationAware.OnNavigatedToAsync(CancellationToken _)
    {
        return LoadMealPlanCommand.ExecuteAsync(null);
    }

    [RelayCommand]
    private async Task LoadMealPlanAsync()
    {
        CurrentState = ViewLoadState.Loading;

        var ok = await ExecuteSafeAsync(
            async () =>
            {
                var plans = await Sender.Send(new GetMealPlansQuery());
                var selected = await Sender.Send(new GetSelectedMealPlanQuery());

                MealPlanList = [with(plans)];
                SelectedMealPlan = selected;
                SelectedMealPlanMini.SetSelectedMealPlan(selected);
            },
            showOverlay: false,
            setErrorState: true);

        if (ok)
        {
            CurrentState = MealPlanList is { Count: > 0 } ? ViewLoadState.Success : ViewLoadState.Empty;
        }
    }

    [RelayCommand]
    private async Task ViewMealPlanDetailsAsync(MealPlan? mealPlan)
    {
        if (mealPlan is null)
        {
            return;
        }

        await Navigation.PushAsync<MealPlanDetailsViewModel, MealPlanDetailsParameter>(
            new MealPlanDetailsParameter(mealPlan, SelectedMealPlan?.MealPlanID));
    }
}
