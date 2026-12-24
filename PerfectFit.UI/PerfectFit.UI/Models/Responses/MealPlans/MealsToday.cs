using System;
using System.Collections.Generic;
using System.Text;
using System.Text.Json.Serialization;

namespace PerfectFit.UI.Models.Responses.MealPlans
{
    public class MealsToday
    {
        [JsonPropertyName("id")]
        public Guid MealPlanID { get; set; }

        [JsonPropertyName("mealsToday")]
        public List<MarkedMeal> MarkedMeals { get; set; }
    }
}
