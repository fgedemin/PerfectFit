using System.Text.Json.Serialization;

namespace PerfectFit.Client.Core.Models.Requests;

public sealed class MealToday
{
    [JsonPropertyName("mealType")]
    public MealType MealType { get; set; }
}
