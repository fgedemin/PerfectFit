namespace PerfectFit.Client.Core.Models.Responses.WorkoutPlans;

public sealed class CoachPreferredWorkoutPlan
{
    public Guid CoachID { get; set; }

    public List<WorkoutPlan> WorkoutPlans { get; set; } = [];

    public static CoachPreferredWorkoutPlan Flatten(Unflattened.CoachPreferredWorkoutPlan source) => new()
    {
        CoachID = source.CoachID,
        WorkoutPlans = source.WorkoutPlans?.Where(e => e.WorkoutPlan is not null).Select(e => WorkoutPlan.Flatten(e.WorkoutPlan!)).ToList() ?? []
    };
}
