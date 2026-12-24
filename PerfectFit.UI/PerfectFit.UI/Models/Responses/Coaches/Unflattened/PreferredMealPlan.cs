using PerfectFit.UI.Models.Responses.MealPlans;
using System;
using System.Collections.Generic;
using System.Text;
using System.Text.Json.Serialization;

namespace PerfectFit.UI.Models.Responses.Coaches.Unflattened
{
    public class PreferredMealPlan
    {
        [JsonPropertyName("mealPlan")]
        public MealPlan MealPlan { get; set; }
    }
}
