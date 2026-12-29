using System.Text.Json.Serialization;

namespace PerfectFit.Client.Core.Models.Requests;

public sealed class WorkoutSessionDetail
{
    [JsonPropertyName("workoutRoutineID")]
    public Guid WorkoutRoutineID { get; set; }

    [JsonPropertyName("duration")]
    public int Duration { get; set; }
}
