using System.Text.Json.Serialization;

namespace PerfectFit.Client.Core.Models.Responses.Errors;

public sealed class ErrorResponse
{
    [JsonPropertyName("errorMessage")]
    public string? ErrorMessage { get; set; }
}
