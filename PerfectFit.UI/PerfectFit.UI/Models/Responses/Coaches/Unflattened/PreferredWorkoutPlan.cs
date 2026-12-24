using PerfectFit.UI.Models.Responses.WorkoutPlans.Unflattened;
using System;
using System.Collections.Generic;
using System.Text;
using System.Text.Json.Serialization;

namespace PerfectFit.UI.Models.Responses.Coaches.Unflattened
{
    public class PreferredWorkoutPlan
    {
        [JsonPropertyName("workoutPlan")]
        public WorkoutPlan WorkoutPlan { get; set; }
    }
}
