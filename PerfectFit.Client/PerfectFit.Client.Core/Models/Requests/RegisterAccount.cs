using System.Text.Json.Serialization;

namespace PerfectFit.Client.Core.Models.Requests;

public sealed class RegisterAccount
{
    [JsonPropertyName("emailAddress")]
    public string EmailAddress { get; set; } = string.Empty;

    [JsonPropertyName("password")]
    public string Password { get; set; } = string.Empty;

    [JsonPropertyName("confirmPassword")]
    public string ConfirmPassword { get; set; } = string.Empty;

    [JsonPropertyName("fullName")]
    public string FullName { get; set; } = string.Empty;

    [JsonPropertyName("gender")]
    public char Gender { get; set; }

    [JsonPropertyName("birthDate")]
    public DateTime BirthDate { get; set; }
}
