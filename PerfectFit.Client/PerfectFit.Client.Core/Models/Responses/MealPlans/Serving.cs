using PerfectFit.Client.Core.Models.Responses.Foods;
using System.Text.Json.Serialization;

namespace PerfectFit.Client.Core.Models.Responses.MealPlans;

public sealed class Serving
{
    [JsonPropertyName("food")]
    public Food Food { get; set; } = new();

    [JsonPropertyName("factor")]
    public int Factor { get; set; }

    [JsonIgnore]
    public double TotalCalories => (Food?.Nutrient?.Calories ?? 0d) * Factor;

    [JsonIgnore]
    public double TotalProtein => (Food?.Nutrient?.Proteins ?? 0d) * Factor;

    [JsonIgnore]
    public double TotalCarbs => (Food?.Nutrient?.Carbohydrates ?? 0d) * Factor;

    [JsonIgnore]
    public double TotalFats => (Food?.Nutrient?.Fats ?? 0d) * Factor;
}
