using System.Text.Json.Serialization;

namespace PerfectFit.Client.Core.Models.Responses.MealPlans;

public sealed class MealPlan
{
    [JsonPropertyName("id")]
    public Guid MealPlanID { get; set; }

    [JsonPropertyName("name")]
    public string Name { get; set; } = string.Empty;

    [JsonPropertyName("description")]
    public string Description { get; set; } = string.Empty;

    [JsonPropertyName("totalRatings")]
    public double AverageRatings { get; set; }

    [JsonPropertyName("meals")]
    public List<Meal> Meals { get; set; } = [];
}
