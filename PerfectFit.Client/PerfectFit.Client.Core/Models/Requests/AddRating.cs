using System.Text.Json.Serialization;

namespace PerfectFit.Client.Core.Models.Requests;

public sealed class AddRating
{
    [JsonPropertyName("value")]
    public int Value { get; set; }
}
