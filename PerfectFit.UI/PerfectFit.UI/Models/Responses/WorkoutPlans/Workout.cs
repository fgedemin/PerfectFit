using System;
using System.Collections.Generic;
using System.Text;
using System.Text.Json.Serialization;

namespace PerfectFit.UI.Models.Responses.WorkoutPlans
{
    public class Workout
    {
        [JsonPropertyName("name")]
        public string Name { get; set; }
        [JsonPropertyName("gif")]
        public string GIFLink { get; set; }
    }
}
