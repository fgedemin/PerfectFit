using PerfectFit.Client.Core.Models.Responses.WorkoutPlans;
using System.Text.Json.Serialization;

namespace PerfectFit.Client.Core.Models.Responses.Activities;

public sealed class WorkoutSessionActivity : Activity
{
    [JsonPropertyName("workoutSession")]
    public WorkoutSession WorkoutSession { get; set; } = new();

    public override string DisplayTitle => $"Workout Session ({WorkoutSession.Details.Count} routines)";
    public override string DisplaySubtitle => $"{DateRecorded:MMM d, yyyy} · {WorkoutSession.TotalDuration}s";
    public override string DisplayBadge => $"{WorkoutSession.CaloriesBurned:F0} kcal";
}
