using System;
using System.Collections.Generic;
using System.Text;
using System.Text.Json.Serialization;

namespace PerfectFit.UI.Models.Responses.WorkoutPlans
{
    public class WorkoutSessionDetail
    {
        [JsonPropertyName("workoutRoutine")]
        public WorkoutRoutine WorkoutRoutine { get; set; }

        [JsonPropertyName("duration")]
        public int Duration { get; set; }
    }
}
