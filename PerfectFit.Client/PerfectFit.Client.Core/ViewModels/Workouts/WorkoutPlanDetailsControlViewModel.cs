using CommunityToolkit.Mvvm.ComponentModel;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Models.Responses.WorkoutPlans;

namespace PerfectFit.Client.Core.ViewModels.Workouts;

public sealed partial class WorkoutPlanDetailsControlViewModel : ObservableObject
{
    [ObservableProperty]
    public partial WorkoutPlan WorkoutPlan { get; set; } = new();

    public void SetWorkoutPlan(WorkoutPlan? plan) => WorkoutPlan = plan ?? new WorkoutPlan();
}

public sealed partial class WorkoutPlanDetailsViewModel(WorkoutPlanDetailsControlViewModel details) : ObservableObject, INavigationAware<WorkoutPlan>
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
