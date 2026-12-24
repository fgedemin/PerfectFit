using PerfectFit.UI.Models.Responses.Coaches.Unflattened;
using System;
using System.Collections.Generic;
using System.Text;
using System.Text.Json.Serialization;

namespace PerfectFit.UI.Models.Responses.WorkoutPlans.Unflattened
{
    public class CoachPreferredWorkoutPlan
    {
        [JsonPropertyName("id")]
        public Guid CoachID { get; set; }

        [JsonPropertyName("preferredWorkoutPlans")]
        public List<PreferredWorkoutPlan> WorkoutPlans { get; set; }
    }
}
