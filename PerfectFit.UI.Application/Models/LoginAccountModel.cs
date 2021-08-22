using System.Text.Json.Serialization;

namespace PerfectFit.UI.Application.Models
{
    public class LoginAccountModel
    {
        [JsonPropertyName("emailAddress")]
        public string EmailAddress { get; set; }

        [JsonPropertyName("password")]
        public string Password { get; set; }
    }
}
