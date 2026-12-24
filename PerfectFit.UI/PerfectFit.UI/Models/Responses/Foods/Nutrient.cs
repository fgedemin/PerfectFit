using System;
using System.Collections.Generic;
using System.Text;
using System.Text.Json.Serialization;

namespace PerfectFit.UI.Models.Responses.Foods
{
    public class Nutrient
    {
        [JsonPropertyName("carbohydrates")]
        public float Carbohydrates { get; set; }

        [JsonPropertyName("proteins")]
        public float Proteins { get; set; }

        [JsonPropertyName("fats")]
        public float Fats { get; set; }

        [JsonPropertyName("calories")]
        public float Calories { get; set; }
    }
}
