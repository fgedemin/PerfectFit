using System.Collections.ObjectModel;
using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Models.Responses.MealPlans;
using PerfectFit.Client.Core.ViewModels.MealPlans;

namespace PerfectFit.Client.Core.ViewModels.Coaches;

public sealed partial class CoachPreferredMealPlanViewModel(INavigationService navigation) : ObservableObject, INavigationAware<List<MealPlan>>
{
    [ObservableProperty]
    public partial ObservableCollection<MealPlan> MealPlans { get; set; } = [];

    Task INavigationAware<List<MealPlan>>.OnNavigatedToAsync(List<MealPlan> parameter, CancellationToken _)
    {
        MealPlans = [with(parameter ?? [])];

        return Task.CompletedTask;
    }

    [RelayCommand]
    private async Task ViewMealPlanDetailsAsync(MealPlan? mealPlan)
    {
        if (mealPlan is null)
        {
            return;
        }

        await navigation.PushAsync<CoachPreferredMealPlanDetailsViewModel, MealPlan>(mealPlan);
    }
}

public sealed partial class CoachPreferredMealPlanDetailsViewModel(MealPlanDetailsControlViewModel details) : ObservableObject, INavigationAware<MealPlan>
{
    [ObservableProperty]
    public partial MealPlan MealPlan { get; set; } = new();

    public MealPlanDetailsControlViewModel Details { get; } = details;

    Task INavigationAware<MealPlan>.OnNavigatedToAsync(MealPlan parameter, CancellationToken _)
    {
        MealPlan = parameter ?? new MealPlan();
        Details.SetMealPlan(MealPlan);

        return Task.CompletedTask;
    }
}
