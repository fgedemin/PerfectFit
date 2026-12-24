using System;
using System.Collections.Generic;
using System.Text;
using System.Text.Json.Serialization;

namespace PerfectFit.UI.Models.Responses.WorkoutPlans
{
    public class WarmupWorkoutRoutine : WorkoutRoutine
    {
        [JsonPropertyName("workout")]
        public Workout Workout { get; set; }
    }
}
