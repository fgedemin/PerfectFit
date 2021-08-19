using System.ComponentModel.DataAnnotations;

using static PerfectFit.API.Constants.DataAnnotationConstants;

namespace PerfectFit.API.Models.Requests.Account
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
