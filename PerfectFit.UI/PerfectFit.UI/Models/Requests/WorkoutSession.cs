using System;
using System.Collections.Generic;
using System.Text;
using System.Text.Json.Serialization;

namespace PerfectFit.UI.Models.Requests
{
    public class WorkoutSession
    {
        [JsonPropertyName("details")]
        public List<WorkoutSessionDetail> Details { get; set; }
    }
}
