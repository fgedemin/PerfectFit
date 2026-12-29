using PerfectFit.Client.Core.Serialization;
using System.Text.Json.Serialization;

namespace PerfectFit.Client.Core.Models.Responses.Activities;

[JsonConverter(typeof(ActivityBaseClassConverter))]
public abstract class Activity
{
    [JsonPropertyName("id")]
    public Guid ActivityID { get; set; }

    [JsonPropertyName("dateRecorded")]
    public DateTime DateRecorded { get; set; }

    [JsonPropertyName("activityType")]
    public ActivityType ActivityType { get; set; }

    [JsonIgnore]
    public abstract string DisplayTitle { get; }

    [JsonIgnore]
    public abstract string DisplaySubtitle { get; }

    [JsonIgnore]
    public abstract string DisplayBadge { get; }
}
