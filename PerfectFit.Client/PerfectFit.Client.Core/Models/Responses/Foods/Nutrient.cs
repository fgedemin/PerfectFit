using System.Text.Json.Serialization;

namespace PerfectFit.Client.Core.Models.Responses.Foods;

public sealed class Nutrient
{
    [JsonPropertyName("carbohydrates")]
    public float Carbohydrates { get; set; }

    [JsonPropertyName("proteins")]
    public float Proteins { get; set; }

    [JsonPropertyName("fats")]
    public float Fats { get; set; }

    [JsonPropertyName("calories")]
    public float Calories { get; set; }
}
