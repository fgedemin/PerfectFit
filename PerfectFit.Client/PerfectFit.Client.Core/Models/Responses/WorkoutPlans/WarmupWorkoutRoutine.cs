using System.Text.Json.Serialization;

namespace PerfectFit.Client.Core.Models.Responses.WorkoutPlans;

public sealed class WarmupWorkoutRoutine : WorkoutRoutine
{
    [JsonPropertyName("workout")]
    public Workout Workout { get; set; } = new();
}
