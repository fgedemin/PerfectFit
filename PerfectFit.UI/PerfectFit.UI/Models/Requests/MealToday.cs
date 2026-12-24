using PerfectFit.UI.Models.Enums;
using System.Text.Json.Serialization;

namespace PerfectFit.UI.Models.Requests
{
    public class MealToday
    {
        [JsonPropertyName("mealType")]
        public MealType MealType { get; set; }
    }
}
