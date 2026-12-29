using PerfectFit.Client.Core.Models.Responses.MealPlans;
using System.Text.Json.Serialization;

namespace PerfectFit.Client.Core.Models.Responses.Coaches.Unflattened;

public sealed class PreferredMealPlan
{
    [JsonPropertyName("mealPlan")]
    public MealPlan? MealPlan { get; set; }
}
