using System;
using System.Collections.Generic;
using System.Text;
using System.Text.Json.Serialization;

namespace PerfectFit.UI.Models.Requests
{
    public class AddAnthropometry
    {
        [JsonPropertyName("height")]
        public float Height { get; set; }

        [JsonPropertyName("weight")]
        public float Weight { get; set; }
    }
}
