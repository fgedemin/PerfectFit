namespace PerfectFit.Client.Core.Models.Responses.WorkoutPlans;

public sealed class WorkoutPlan
{
    public Guid WorkoutPlanID { get; set; }

    public string Name { get; set; } = string.Empty;

    public string ImageLink { get; set; } = string.Empty;

    public List<WorkoutRoutine> WorkoutRoutines { get; set; } = [];

    public static WorkoutPlan Flatten(Unflattened.WorkoutPlan workoutPlan) => new()
    {
        WorkoutPlanID = workoutPlan.WorkoutPlanID,
        Name = workoutPlan.Name ?? string.Empty,
        ImageLink = workoutPlan.ImageLink ?? string.Empty,
        WorkoutRoutines = workoutPlan.WorkoutRoutines?.Where(e => e.WorkoutRoutine is not null).Select(e => e.WorkoutRoutine!).ToList() ?? []
    };
}
