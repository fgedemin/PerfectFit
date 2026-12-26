using System.Text.Json.Serialization;

namespace PerfectFit.Client.Core.Models.Requests;

public sealed class UpdatePassword
{
    [JsonPropertyName("oldPassword")]
    public string OldPassword { get; set; } = string.Empty;

    [JsonPropertyName("newPassword")]
    public string NewPassword { get; set; } = string.Empty;

    [JsonPropertyName("ConfirmPassword")]
    public string ConfirmPassword { get; set; } = string.Empty;
}
