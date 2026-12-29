using PerfectFit.Client.Core.Models.Responses.Accounts;
using System.Text.Json.Serialization;

namespace PerfectFit.Client.Core.Models.Responses.Coaches.Unflattened;

public sealed class Coach
{
    [JsonPropertyName("id")]
    public Guid CoachID { get; set; }

    [JsonPropertyName("personalInformation")]
    public PersonalInformation? PersonalInformation { get; set; }

    [JsonPropertyName("anthropometry")]
    public Anthropometry? Anthropometry { get; set; }

    [JsonPropertyName("preferredMealPlans")]
    public List<PreferredMealPlan>? PreferredMealPlans { get; set; }

    [JsonPropertyName("preferredWorkoutPlans")]
    public List<PreferredWorkoutPlan>? PreferredWorkoutPlans { get; set; }

    [JsonPropertyName("totalRatings")]
    public double AverageRatings { get; set; }
}
