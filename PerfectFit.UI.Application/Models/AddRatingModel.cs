using System.Text.Json.Serialization;

namespace PerfectFit.UI.Application.Models
{
    public class AddRatingModel
    {
        [JsonPropertyName("value")]
        public int Value { get; set; }
    }
}
