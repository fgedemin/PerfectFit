using System.Text.Json.Serialization;

namespace PerfectFit.UI.Logic.Models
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
