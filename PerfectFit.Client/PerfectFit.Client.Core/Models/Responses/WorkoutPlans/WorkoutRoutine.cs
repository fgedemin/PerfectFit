using PerfectFit.Client.Core.Serialization;
using System.Text.Json.Serialization;

namespace PerfectFit.Client.Core.Models.Responses.WorkoutPlans;

[JsonConverter(typeof(WorkoutRoutineBaseClassConverter))]
public abstract class WorkoutRoutine
{
    [JsonPropertyName("id")]
    public Guid WorkoutRoutineID { get; set; }

    [JsonPropertyName("duration")]
    public int Duration { get; set; }

    [JsonPropertyName("routineType")]
    public RoutineType RoutineType { get; set; }

    [JsonIgnore]
    public string DisplayName => this switch
    {
        MainWorkoutRoutine m => m.Workout?.Name ?? "Main Exercise",
        WarmupWorkoutRoutine w => w.Workout?.Name ?? "Warmup",
        _ => "Rest"
    };
}
