using PerfectFit.UI.Models.Responses.Foods;
using System;
using System.Collections.Generic;
using System.Text;
using System.Text.Json.Serialization;

namespace PerfectFit.UI.Models.Responses.MealPlans
{
    public class Serving
    {
        [JsonPropertyName("food")]
        public Food Food { get; set; }

        [JsonPropertyName("factor")]
        public int Factor { get; set; }

        public double TotalCalories
            => (Food?.Nutrient?.Calories ?? 0) * Factor;
    }
}
