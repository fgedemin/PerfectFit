using System.Text.Json.Serialization;

namespace PerfectFit.Client.Core.Models.Requests;

public sealed class AddAnthropometry
{
    [JsonPropertyName("height")]
    public float Height { get; set; }

    [JsonPropertyName("weight")]
    public float Weight { get; set; }
}
