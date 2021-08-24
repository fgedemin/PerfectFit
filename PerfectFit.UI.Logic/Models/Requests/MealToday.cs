using PerfectFit.UI.Logic.Common;
using System.Text.Json.Serialization;

namespace PerfectFit.UI.Logic.Models.Requests
{
    public class MealToday
    {
        [JsonPropertyName("mealType")]
        public MealType MealType { get; set; }
    }
}
