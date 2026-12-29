using System.Text.Json.Serialization;

namespace PerfectFit.Client.Core.Models.Responses.WorkoutPlans.Unflattened;

public sealed class WorkoutPlan
{
    [JsonPropertyName("id")]
    public Guid WorkoutPlanID { get; set; }

    [JsonPropertyName("name")]
    public string? Name { get; set; }

    [JsonPropertyName("imageLink")]
    public string? ImageLink { get; set; }

    [JsonPropertyName("workoutRoutines")]
    public List<WorkoutRoutineOnPlan>? WorkoutRoutines { get; set; }
}
