using System.Text.Json.Serialization;

namespace PerfectFit.Client.Core.Models.Requests;

public sealed class AccountToken
{
    [JsonPropertyName("accessToken")]
    public string Access { get; set; } = string.Empty;

    [JsonPropertyName("refreshToken")]
    public string? Refresh { get; set; }
}
