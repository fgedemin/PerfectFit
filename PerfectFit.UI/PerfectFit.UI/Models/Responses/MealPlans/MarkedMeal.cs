using System;
using System.Collections.Generic;
using System.Text;
using System.Text.Json.Serialization;

namespace PerfectFit.UI.Models.Responses.MealPlans
{
    public class MarkedMeal
    {
        [JsonPropertyName("isChecked")]
        public bool IsChecked { get; set; }
        
        [JsonPropertyName("meal")]
        public Meal Meal { get; set; }
    }
}
