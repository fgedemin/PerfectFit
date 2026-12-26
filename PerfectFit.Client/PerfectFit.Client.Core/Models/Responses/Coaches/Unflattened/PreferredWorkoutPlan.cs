using System.Text.Json.Serialization;
using UnflattenedWorkoutPlan = PerfectFit.Client.Core.Models.Responses.WorkoutPlans.Unflattened.WorkoutPlan;

namespace PerfectFit.Client.Core.Models.Responses.Coaches.Unflattened;

public sealed class PreferredWorkoutPlan
{
    [JsonPropertyName("workoutPlan")]
    public UnflattenedWorkoutPlan? WorkoutPlan { get; set; }
}
