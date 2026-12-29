using System.Text.Json.Serialization;

namespace PerfectFit.Client.Core.Models.Requests;

public sealed class WorkoutSession
{
    [JsonPropertyName("details")]
    public List<WorkoutSessionDetail> Details { get; set; } = [];
}
