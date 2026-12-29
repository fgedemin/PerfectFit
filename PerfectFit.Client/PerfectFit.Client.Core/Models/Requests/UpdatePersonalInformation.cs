using System.Text.Json.Serialization;

namespace PerfectFit.Client.Core.Models.Requests;

public sealed class UpdatePersonalInformation
{
    [JsonPropertyName("fullName")]
    public string FullName { get; set; } = string.Empty;

    [JsonPropertyName("gender")]
    public char Gender { get; set; }

    [JsonPropertyName("birthDate")]
    public DateTime BirthDate { get; set; }
}
