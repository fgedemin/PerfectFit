using System.Text.Json.Serialization;

namespace PerfectFit.UI.Application.Models
{
    public class UpdatePasswordModel
    {
        [JsonPropertyName("oldPassword")]
        public string OldPassword { get; set; }

        [JsonPropertyName("newPassword")]
        public string NewPassword { get; set; }

        [JsonPropertyName("confirmPassword")]
        public string ConfirmPassword { get; set; }
    }
}
