using System.Text.Json.Serialization;

namespace PerfectFit.Client.Core.Models.Responses.WorkoutPlans;

public sealed class MainWorkoutRoutine : WorkoutRoutine
{
    [JsonPropertyName("workout")]
    public Workout Workout { get; set; } = new();

    [JsonPropertyName("sets")]
    public int Sets { get; set; }

    [JsonPropertyName("caloriesBurned")]
    public double CaloriesBurned { get; set; }
}
