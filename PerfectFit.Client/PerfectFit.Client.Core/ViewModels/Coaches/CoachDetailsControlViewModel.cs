using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Models.Responses.Coaches;
using PerfectFit.Client.Core.Models.Responses.MealPlans;
using PerfectFit.Client.Core.Models.Responses.WorkoutPlans;

namespace PerfectFit.Client.Core.ViewModels.Coaches;

public sealed partial class CoachDetailsControlViewModel(INavigationService navigation) : ObservableObject
{
    [ObservableProperty]
    public partial Coach Coach { get; set; } = new();

    public void SetCoach(Coach? coach)
    {
        Coach = coach ?? new Coach();
    }

    [RelayCommand]
    private Task ViewMealPlansAsync()
    {
        return navigation.PushAsync<CoachPreferredMealPlanViewModel, List<MealPlan>>(Coach.PreferredMealPlans);
    }

    [RelayCommand]
    private Task ViewWorkoutPlansAsync()
    {
        return navigation.PushAsync<CoachPreferredWorkoutPlanViewModel, List<WorkoutPlan>>(Coach.PreferredWorkoutPlans);
    }
}
