using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Models.Responses.MealPlans;

namespace PerfectFit.Client.Core.ViewModels.MealPlans;

public sealed partial class MealPlanMiniViewModel(INavigationService navigation) : ObservableObject
{
    private MealPlan? selectedMealPlan;

    [ObservableProperty]
    public partial string SelectedMealPlanName { get; set; } = string.Empty;

    [ObservableProperty]
    public partial double AverageRatings { get; set; }

    [ObservableProperty]
    public partial bool HasData { get; set; }

    public void SetSelectedMealPlan(MealPlan? mealPlan)
    {
        selectedMealPlan = mealPlan;
        HasData = mealPlan is not null;
        SelectedMealPlanName = mealPlan?.Name ?? string.Empty;
        AverageRatings = mealPlan?.AverageRatings ?? 0;
    }

    [RelayCommand]
    private async Task ViewSelectedMealPlanAsync()
    {
        if (selectedMealPlan is null)
        {
            return;
        }

        await navigation.PushAsync<SelectedMealPlanDetailsViewModel, MealPlan>(selectedMealPlan);
    }

    [RelayCommand]
    private Task ViewMealsTodayAsync()
    {
        return navigation.PushAsync<MealsTodayViewModel>();
    }
}
