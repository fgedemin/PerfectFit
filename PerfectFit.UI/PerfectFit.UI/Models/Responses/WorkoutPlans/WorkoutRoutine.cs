using PerfectFit.UI.Converters;
using PerfectFit.UI.Models.Enums;
using System;
using System.Collections.Generic;
using System.Text;
using System.Text.Json.Serialization;

namespace PerfectFit.UI.Models.Responses.WorkoutPlans
{
    [JsonConverter(typeof(WorkoutRoutineBaseClassConverter))]
    public abstract class WorkoutRoutine
    {
        [JsonPropertyName("id")]
        public Guid WorkoutRoutineID { get; set; }

        [JsonPropertyName("duration")]
        public int Duration { get; set; }
        
        [JsonPropertyName("routineType")]
        public RoutineType RoutineType { get; set; }
    }
}
