using System.Text.Json.Serialization;

namespace PerfectFit.Client.Core.Models.Responses.MealPlans;

public sealed class MealsToday
{
    [JsonPropertyName("id")]
    public Guid MealPlanID { get; set; }

    [JsonPropertyName("mealsToday")]
    public List<MarkedMeal> MarkedMeals { get; set; } = [];
}
