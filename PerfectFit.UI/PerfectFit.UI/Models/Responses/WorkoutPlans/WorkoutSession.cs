using System;
using System.Collections.Generic;
using System.Text;
using System.Text.Json.Serialization;

namespace PerfectFit.UI.Models.Responses.WorkoutPlans
{
    public class WorkoutSession
    {
        [JsonPropertyName("details")]
        public List<WorkoutSessionDetail> Details { get; set; }

        [JsonPropertyName("caloriesBurned")]
        public double CaloriesBurned { get; set; }

        [JsonPropertyName("totalDuration")]
        public int TotalDuration { get; set; }
    }
}
