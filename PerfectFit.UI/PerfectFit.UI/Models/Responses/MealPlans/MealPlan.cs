using System;
using System.Collections.Generic;
using System.Text;
using System.Text.Json.Serialization;

namespace PerfectFit.UI.Models.Responses.MealPlans
{
    public class MealPlan
    {
        [JsonPropertyName("id")]
        public Guid MealPlanID { get; set; }

        [JsonPropertyName("name")]
        public string Name { get; set; }

        [JsonPropertyName("description")]
        public string Description { get; set; }

        [JsonPropertyName("totalRatings")]
        public double AverageRatings { get; set; }

        [JsonPropertyName("meals")]
        public List<Meal> Meals { get; set; }
    }
}
