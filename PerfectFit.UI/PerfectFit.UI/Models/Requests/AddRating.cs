using System.Text.Json.Serialization;

namespace PerfectFit.UI.Models.Requests
{
    public class AddRating
    {
        [JsonPropertyName("value")]
        public int Value { get; set; }
    }
}
