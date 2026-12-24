using PerfectFit.API.Models.Attributes;
using System.ComponentModel.DataAnnotations;

using static PerfectFit.API.Constants.DataAnnotationConstants;

namespace PerfectFit.API.Models.Requests.Account
{
    public class UpdatePasswordModel
    {
        [Required(ErrorMessage = "Current Password is Required!")]
        public string OldPassword { get; set; }

        [Required(ErrorMessage = "New Password is Required!")]
        [MaxLength(PASSWORD_MAX_LENGTH, ErrorMessage = PASSWORD_MAX_LENGTH_ERROR_MESSAGE)]
        [MinLength(PASSWORD_MIN_LENGTH, ErrorMessage = PASSWORD_MIN_LENGTH_ERROR_MESSAGE)]
        [Password]
        public string NewPassword { get; set; }

        [Required]
        [Compare(nameof(NewPassword), ErrorMessage = "New Password and Confirm Password do not Match!")]
        public string ConfirmPassword { get; set; }
    }
}
