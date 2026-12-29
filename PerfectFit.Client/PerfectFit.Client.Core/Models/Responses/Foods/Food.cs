using System.Text.Json.Serialization;

namespace PerfectFit.Client.Core.Models.Responses.Foods;

public sealed class Food
{
    [JsonPropertyName("id")]
    public Guid ID { get; set; }

    [JsonPropertyName("name")]
    public string Name { get; set; } = string.Empty;

    [JsonPropertyName("nutrient")]
    public Nutrient Nutrient { get; set; } = new();
}
