using System.Text.Json.Serialization;

namespace PerfectFit.Client.Core.Models.Responses.WorkoutPlans;

public sealed class WorkoutSession
{
    [JsonPropertyName("details")]
    public List<WorkoutSessionDetail> Details { get; set; } = [];

    [JsonPropertyName("caloriesBurned")]
    public double CaloriesBurned { get; set; }

    [JsonPropertyName("totalDuration")]
    public int TotalDuration { get; set; }
}
