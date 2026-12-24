using System;
using System.Collections.Generic;
using System.Text;
using System.Text.Json.Serialization;

namespace PerfectFit.UI.Models.Responses.Accounts
{
    public class Anthropometry
    {
        [JsonPropertyName("height")]
        public float Height { get; set; }

        [JsonPropertyName("weight")]
        public float Weight { get; set; }

        [JsonPropertyName("dateRecorded")]
        public DateTime DateRecorded { get; set; }

        [JsonIgnore]
        public double BMI => Weight / (Height * Height * 0.0001);

        [JsonIgnore]
        public string Status
        {
            get
            {
                if (BMI >= 30.00)
                    return "You are Obese!";
                if (BMI >= 25.00)
                    return "You are Overweight!";
                if (BMI >= 18.50)
                    return "You are Healthy.";

                return "You are Underweight!";
            }
        }
    }
}
