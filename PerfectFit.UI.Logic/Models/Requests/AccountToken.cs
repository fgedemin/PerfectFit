using System.Text.Json.Serialization;

namespace PerfectFit.UI.Logic.Models
{
    public class AccountToken
    {
        [JsonPropertyName("accessToken")]
        public string Access { get; set; }
        [JsonPropertyName("accessToken")]
        public string Refresh { get; set; }
    }
}
