using PerfectFit.UI.Models.Responses.Accounts;
using System;
using System.Collections.Generic;
using System.Text;
using System.Text.Json.Serialization;

namespace PerfectFit.UI.Models.Responses.Coaches.Unflattened
{
    public class Coach
    {
        [JsonPropertyName("id")]
        public Guid CoachID { get; set; }

        [JsonPropertyName("personalInformation")]
        public PersonalInformation PersonalInformation { get; set; }

        [JsonPropertyName("anthropometry")]
        public Anthropometry Anthropometry { get; set; }

        [JsonPropertyName("preferredMealPlans")]
        public List<PreferredMealPlan> PreferredMealPlans { get; set; }

        [JsonPropertyName("preferredWorkoutPlans")]
        public List<PreferredWorkoutPlan> PreferredWorkoutPlans { get; set; }

        [JsonPropertyName("totalRatings")]
        public double AverageRatings { get; set; }
    }
}
