using System;
using System.Text.Json.Serialization;

namespace PerfectFit.UI.Models.Requests
{
    public class UpdatePersonalInformation
    {
        [JsonPropertyName("fullName")]
        public string FullName { get; set; }

        [JsonPropertyName("gender")]
        public char Gender { get; set; }

        [JsonPropertyName("birthDate")]
        public DateTime BirthDate { get; set; }
    }
}
