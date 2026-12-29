using System.Text.Json.Serialization;

namespace PerfectFit.Client.Core.Models.Responses.MealPlans;

public sealed class Meal
{
    [JsonPropertyName("mealType")]
    public MealType MealType { get; set; }

    [JsonPropertyName("dayOfWeek")]
    public DayOfWeek DayOfWeek { get; set; }

    [JsonPropertyName("totalCalories")]
    public double TotalCalories { get; set; }

    [JsonPropertyName("servings")]
    public List<Serving> Servings { get; set; } = [];

    [JsonIgnore]
    public double TotalProtein => Servings.Sum(s => (s.Food?.Nutrient?.Proteins ?? 0d) * s.Factor);

    [JsonIgnore]
    public double TotalCarbs => Servings.Sum(s => (s.Food?.Nutrient?.Carbohydrates ?? 0d) * s.Factor);

    [JsonIgnore]
    public double TotalFats => Servings.Sum(s => (s.Food?.Nutrient?.Fats ?? 0d) * s.Factor);

    [JsonIgnore]
    public string SummaryLine => string.Join(" · ", Servings.Take(3).Select(s => s.Food?.Name).Where(n => string.IsNullOrWhiteSpace(n) is false));
}
