using PerfectFit.Application.Models.Attributes;
using System.ComponentModel.DataAnnotations;

using static PerfectFit.Application.Constants.DataAnnotationConstants;

namespace PerfectFit.Application.Models.Requests.Accounts
{
    public class UpdatePasswordRequest
    {
        [Required(ErrorMessage = PASSWORD_REQUIRED_ERROR_MESSAGE)]
        public string OldPassword { get; set; }

        [Required(ErrorMessage = PASSWORD_REQUIRED_ERROR_MESSAGE)]
        [MaxLength(PASSWORD_MAX_LENGTH, ErrorMessage = PASSWORD_MAX_LENGTH_ERROR_MESSAGE)]
        [MinLength(PASSWORD_MIN_LENGTH, ErrorMessage = PASSWORD_MIN_LENGTH_ERROR_MESSAGE)]
        [PasswordFormat]
        public string NewPassword { get; set; }

        [Required]
        [Compare("NewPassword", ErrorMessage = PASSWORDS_DO_NOT_MATCH_ERROR_MESSAGE)]
        public string ConfirmPassword { get; set; }
    }
}
