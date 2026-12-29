using PerfectFit.Client.Core.Models.Responses.Coaches.Unflattened;
using System.Text.Json.Serialization;

namespace PerfectFit.Client.Core.Models.Responses.WorkoutPlans.Unflattened;

public sealed class CoachPreferredWorkoutPlan
{
    [JsonPropertyName("id")]
    public Guid CoachID { get; set; }

    [JsonPropertyName("preferredWorkoutPlans")]
    public List<PreferredWorkoutPlan>? WorkoutPlans { get; set; }
}
