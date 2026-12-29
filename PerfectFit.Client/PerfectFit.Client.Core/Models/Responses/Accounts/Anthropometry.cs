using System.Text.Json.Serialization;

namespace PerfectFit.Client.Core.Models.Responses.Accounts;

public sealed class Anthropometry
{
    [JsonPropertyName("height")]
    public float Height { get; set; }

    [JsonPropertyName("weight")]
    public float Weight { get; set; }

    [JsonPropertyName("dateRecorded")]
    public DateTime DateRecorded { get; set; }

    [JsonIgnore]
    public double BMI => Height > 0 ? Weight / (Height * Height * 0.0001) : 0;

    [JsonIgnore]
    public string StausLabel => BMI switch
    {
        >= 30.0 => "Obese",
        >= 25.0 => "Overweight",
        >= 18.5 => "Normal",
        >= 0.00 => "Underweight",
        _ => "Not Recorded"
    };

    [JsonIgnore]
    public string Status => BMI switch
    {
        >= 30.0 => "You are Obese!",
        >= 25.0 => "You are Overweight!",
        >= 18.5 => "You are Normal.",
        >= 0.00 => "You are Underweight!",
        _ => "Record your BMI to track health."
    };
}
