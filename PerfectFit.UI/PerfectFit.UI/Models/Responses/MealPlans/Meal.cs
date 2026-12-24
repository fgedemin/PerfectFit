using PerfectFit.UI.Models.Enums;
using System;
using System.Collections.Generic;
using System.Text;
using System.Text.Json.Serialization;

namespace PerfectFit.UI.Models.Responses.MealPlans
{
    public class Meal
    {
        [JsonPropertyName("mealType")]
        public MealType MealType { get; set; }

        [JsonPropertyName("dayOfWeek")]
        public DayOfWeek DayOfWeek { get; set; }

        [JsonPropertyName("totalCalories")]
        public double TotalCalories { get; set; }

        [JsonPropertyName("servings")]
        public List<Serving> Servings { get; set; }
    }
}
