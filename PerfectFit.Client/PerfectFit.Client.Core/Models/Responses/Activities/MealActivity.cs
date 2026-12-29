using PerfectFit.Client.Core.Models.Responses.MealPlans;
using System.Text.Json.Serialization;

namespace PerfectFit.Client.Core.Models.Responses.Activities;

public sealed class MealActivity : Activity
{
    [JsonPropertyName("meal")]
    public Meal Meal { get; set; } = new();

    public override string DisplayTitle => $"Meal · {Meal.MealType}";
    public override string DisplaySubtitle => $"{DateRecorded:MMM d, yyyy · h:mm tt}";
    public override string DisplayBadge => $"{Meal.TotalCalories:F0} kcal";
}
