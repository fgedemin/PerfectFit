using System.Text.Json.Serialization;

namespace PerfectFit.Client.Core.Models.Responses.MealPlans;

public sealed class MarkedMeal
{
    [JsonPropertyName("isChecked")]
    public bool IsChecked { get; set; }

    [JsonPropertyName("meal")]
    public Meal Meal { get; set; } = new();
}
