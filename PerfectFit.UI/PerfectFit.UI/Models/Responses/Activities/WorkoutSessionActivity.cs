using PerfectFit.UI.Models.Responses.WorkoutPlans;
using System;
using System.Collections.Generic;
using System.Text;
using System.Text.Json.Serialization;

namespace PerfectFit.UI.Models.Responses.Activities
{
    public class WorkoutSessionActivity : Activity
    {
        [JsonPropertyName("workoutSession")]
        public WorkoutSession WorkoutSession { get; set; }
    }
}
