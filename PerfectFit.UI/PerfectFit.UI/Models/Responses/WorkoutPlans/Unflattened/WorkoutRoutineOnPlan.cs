using System;
using System.Collections.Generic;
using System.Text;
using System.Text.Json.Serialization;

namespace PerfectFit.UI.Models.Responses.WorkoutPlans.Unflattened
{
    public class WorkoutRoutineOnPlan
    {
        [JsonPropertyName("workoutRoutine")]
        public WorkoutRoutine WorkoutRoutine { get; set; }
    }
}
