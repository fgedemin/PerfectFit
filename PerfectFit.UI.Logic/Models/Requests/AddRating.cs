using System.Text.Json.Serialization;

namespace PerfectFit.UI.Logic.Models
{
    public class AddRating
    {
        [JsonPropertyName("value")]
        public int Value { get; set; }
    }
}
