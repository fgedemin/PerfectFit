using PerfectFit.UI.Models.Responses.MealPlans;
using System;
using System.Collections.Generic;
using System.Text;
using System.Text.Json.Serialization;

namespace PerfectFit.UI.Models.Responses.Activities
{
    public class MealActivity : Activity
    {
        [JsonPropertyName("meal")]
        public Meal Meal { get; set; }
    }
}
