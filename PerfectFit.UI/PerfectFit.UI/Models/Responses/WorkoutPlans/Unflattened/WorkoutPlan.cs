using System;
using System.Collections.Generic;
using System.Text;
using System.Text.Json.Serialization;

namespace PerfectFit.UI.Models.Responses.WorkoutPlans.Unflattened
{
    public class WorkoutPlan
    {
        [JsonPropertyName("id")]
        public Guid WorkoutPlanID { get; set; }

        [JsonPropertyName("name")]
        public string Name { get; set; }

        [JsonPropertyName("imageLink")]
        public string ImageLink { get; set; }

        [JsonPropertyName("workoutRoutines")]
        public List<WorkoutRoutineOnPlan> WorkoutRoutines { get; set; }
    }
}
