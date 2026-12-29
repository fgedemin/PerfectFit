using System.Text.Json.Serialization;

namespace PerfectFit.Client.Core.Models.Responses.WorkoutPlans.Unflattened;

public sealed class WorkoutRoutineOnPlan
{
    [JsonPropertyName("workoutRoutine")]
    public WorkoutRoutine? WorkoutRoutine { get; set; }
}
