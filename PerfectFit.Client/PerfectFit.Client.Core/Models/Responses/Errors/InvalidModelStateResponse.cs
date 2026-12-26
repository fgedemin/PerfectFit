using System.Text;
using System.Text.Json.Serialization;

namespace PerfectFit.Client.Core.Models.Responses.Errors;

public sealed class InvalidModelStateResponse
{
    [JsonPropertyName("type")]
    public string? Type { get; set; }

    [JsonPropertyName("title")]
    public string? Title { get; set; }

    [JsonPropertyName("status")]
    public int Status { get; set; }

    [JsonPropertyName("traceId")]
    public string? TraceID { get; set; }

    [JsonPropertyName("errors")]
    public IDictionary<string, IEnumerable<string>>? Errors { get; set; }

    public override string ToString()
    {
        if (Errors is null or { Count: 0 })
        {
            return Title ?? "Validation Failed.";
        }

        var builder = new StringBuilder();

        foreach (var error in Errors.SelectMany(x => x.Value))
        {
            builder.AppendLine($" - {error}");
        }

        return builder.ToString().TrimEnd();
    }
}
