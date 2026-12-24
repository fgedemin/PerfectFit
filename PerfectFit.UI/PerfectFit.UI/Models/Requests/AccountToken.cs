using System;
using System.Collections.Generic;
using System.Text;
using System.Text.Json.Serialization;

namespace PerfectFit.UI.Models.Requests
{
    public class AccountToken
    {
        [JsonPropertyName("accessToken")]
        public string Access { get; set; }
        [JsonPropertyName("refreshToken")]
        public string Refresh { get; set; }
    }
}
