using System;
using System.Text.Json.Serialization;

namespace PerfectFit.UI.Application.Models
{
    public class UpdatePersonalInformationModel
    {
        [JsonPropertyName("fullName")]
        public string FullName { get; set; }

        [JsonPropertyName("gender")]
        public char Gender { get; set; }

        [JsonPropertyName("birthDate")]
        public DateTime BirthDate { get; set; }
    }
}
