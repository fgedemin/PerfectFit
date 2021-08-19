using System.ComponentModel.DataAnnotations;

using static PerfectFit.Application.Constants.DataAnnotationConstants;

namespace PerfectFit.Application.Models.Requests.Authentication
{
    public class LoginAccountRequest
    {
        [Required(ErrorMessage = EMAIL_ADDRESS_REQUIRED_ERROR_MESSAGE)]
        [EmailAddress(ErrorMessage = EMAIL_ADDRESS_FORMAT_ERROR_MESSAGE)]
        public string EmailAddress { get; set; }

        [Required(ErrorMessage = PASSWORD_REQUIRED_ERROR_MESSAGE)]
        public string Password { get; set; }
    }
}
