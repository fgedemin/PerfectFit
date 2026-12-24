using System;
using System.Collections.Generic;
using System.Text;
using System.Text.Json.Serialization;

namespace PerfectFit.UI.Models.Responses.WorkoutPlans
{
    public class MainWorkoutRoutine : WorkoutRoutine
    {
        [JsonPropertyName("workout")]
        public Workout Workout { get; set; }
        
        [JsonPropertyName("sets")]
        public int Sets { get; set; }

        [JsonPropertyName("caloriesBurned")]
        public double CaloriesBurned { get; set; }
    }
}
