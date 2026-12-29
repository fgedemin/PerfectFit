using System.Text.Json.Serialization;

namespace PerfectFit.Client.Core.Models.Responses.Accounts;

public sealed class PersonalInformation
{
    [JsonPropertyName("fullName")]
    public string FullName { get; set; } = string.Empty;

    [JsonPropertyName("gender")]
    public char Gender { get; set; }

    [JsonPropertyName("birthDate")]
    public DateTime BirthDate { get; set; }
}
