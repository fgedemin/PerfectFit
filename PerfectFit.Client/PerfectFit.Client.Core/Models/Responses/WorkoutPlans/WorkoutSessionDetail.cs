using System.Text.Json.Serialization;

namespace PerfectFit.Client.Core.Models.Responses.WorkoutPlans;

public sealed class WorkoutSessionDetail
{
    [JsonPropertyName("workoutRoutine")]
    public WorkoutRoutine? WorkoutRoutine { get; set; }

    [JsonPropertyName("duration")]
    public int Duration { get; set; }
}
