using System.Text.Json.Serialization;

namespace PerfectFit.UI.Models.Requests
{
    public class UpdatePassword
    {
        [JsonPropertyName("oldPassword")]
        public string OldPassword { get; set; }

        [JsonPropertyName("newPassword")]
        public string NewPassword { get; set; }

        [JsonPropertyName("confirmPassword")]
        public string ConfirmPassword { get; set; }
    }
}
