using System.Collections.ObjectModel;
using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Models.Responses.WorkoutPlans;
using PerfectFit.Client.Core.ViewModels.Workouts;

namespace PerfectFit.Client.Core.ViewModels.Coaches;

public sealed partial class CoachPreferredWorkoutPlanViewModel(INavigationService navigation) : ObservableObject, INavigationAware<List<WorkoutPlan>>
{
    [ObservableProperty]
    public partial ObservableCollection<WorkoutPlan> WorkoutPlans { get; set; } = [];

    Task INavigationAware<List<WorkoutPlan>>.OnNavigatedToAsync(List<WorkoutPlan> parameter, CancellationToken _)
    {
        WorkoutPlans = [with(parameter ?? [])];

        return Task.CompletedTask;
    }

    [RelayCommand]
    private async Task ViewWorkoutPlanDetailsAsync(WorkoutPlan? workoutPlan)
    {
        if (workoutPlan is null)
        {
            return;
        }

        await navigation.PushAsync<CoachPreferredWorkoutPlanDetailsViewModel, WorkoutPlan>(workoutPlan);
    }
}

public sealed partial class CoachPreferredWorkoutPlanDetailsViewModel(WorkoutPlanDetailsControlViewModel details) : ObservableObject, INavigationAware<WorkoutPlan>
{
    [ObservableProperty]
    public partial WorkoutPlan WorkoutPlan { get; set; } = new();

    public WorkoutPlanDetailsControlViewModel Details { get; } = details;

    Task INavigationAware<WorkoutPlan>.OnNavigatedToAsync(WorkoutPlan parameter, CancellationToken _)
    {
        WorkoutPlan = parameter ?? new WorkoutPlan();
        Details.SetWorkoutPlan(WorkoutPlan);

        return Task.CompletedTask;
    }
}
