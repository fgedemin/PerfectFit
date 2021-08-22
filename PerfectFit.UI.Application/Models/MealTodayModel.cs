using PerfectFit.UI.Application.Common;
using System.Text.Json.Serialization;

namespace PerfectFit.UI.Application.Models
{
    public class MealTodayModel
    {
        [JsonPropertyName("mealType")]
        public MealType MealType { get; set; }
    }
}
