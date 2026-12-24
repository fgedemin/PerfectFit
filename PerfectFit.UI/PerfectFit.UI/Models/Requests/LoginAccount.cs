using System.Text.Json.Serialization;

namespace PerfectFit.UI.Models.Requests
{
    public class LoginAccount
    {
        [JsonPropertyName("emailAddress")]
        public string EmailAddress { get; set; }

        [JsonPropertyName("password")]
        public string Password { get; set; }
    }
}
