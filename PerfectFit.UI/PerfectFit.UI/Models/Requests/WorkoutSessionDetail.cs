using System;
using System.Collections.Generic;
using System.Text;
using System.Text.Json.Serialization;

namespace PerfectFit.UI.Models.Requests
{
    public class WorkoutSessionDetail
    {
        [JsonPropertyName("workoutRoutineID")]
        public Guid WorkoutRoutineID { get; set; }

        [JsonPropertyName("duration")]
        public int Duration { get; set; }
    }
}
