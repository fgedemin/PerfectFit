using PerfectFit.UI.Converters;
using PerfectFit.UI.Models.Enums;
using System;
using System.Collections.Generic;
using System.Text;
using System.Text.Json.Serialization;

namespace PerfectFit.UI.Models.Responses.Activities
{
    [JsonConverter(typeof(ActivityBaseClassConverter))]
    public abstract class Activity
    {
        [JsonPropertyName("id")]
        public Guid ActivityID { get; set; }

        [JsonPropertyName("dateRecorded")]
        public DateTime DateRecorded { get; set; }

        [JsonPropertyName("activityType")]
        public ActivityType ActivityType { get; set; }
    }
}
