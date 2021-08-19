using PerfectFit.Application.Models.Attributes;
using System;
using System.ComponentModel.DataAnnotations;

using static PerfectFit.Application.Constants.DataAnnotationConstants;
namespace PerfectFit.Application.Models.Requests.Authentication
{
    public class RegisterAccountRequest
    {
        [Required(ErrorMessage = EMAIL_ADDRESS_REQUIRED_ERROR_MESSAGE)]
        [EmailAddress(ErrorMessage = EMAIL_ADDRESS_FORMAT_ERROR_MESSAGE)]
        [MaxLength(EMAIL_ADDRESS_MAX_LENGTH, ErrorMessage = EMAIL_ADDRESS_MAX_LENGTH_ERROR_MESSAGE)]
        public string EmailAddress { get; set; }

        [Required(ErrorMessage = PASSWORD_REQUIRED_ERROR_MESSAGE)]
        [MaxLength(PASSWORD_MAX_LENGTH, ErrorMessage = PASSWORD_MAX_LENGTH_ERROR_MESSAGE)]
        [MinLength(PASSWORD_MIN_LENGTH, ErrorMessage = PASSWORD_MIN_LENGTH_ERROR_MESSAGE)]
        [PasswordFormat]
        public string Password { get; set; }

        [Required]
        [Compare("Password", ErrorMessage = PASSWORDS_DO_NOT_MATCH_ERROR_MESSAGE)]
        public string ConfirmPassword { get; set; }

        [Required(ErrorMessage = NAME_REQUIRED_ERROR_MESSAGE)]
        public string FullName { get; set; }

        [Required(ErrorMessage = GENDER_REQUIRED_ERROR_MESSAGE)]
        [GenderFormat(ErrorMessage = GENDER_INVALID_ERROR_MESSAGE)]
        public char Gender { get; set; }

        [Required(ErrorMessage = BIRTH_DATE_REQUIRED_ERROR_MESSAGE)]
        [BirthDate(ErrorMessage = BIRTH_DATE_INVALID_ERROR_MESSAGE)]
        public DateTime BirthDate { get; set; }
    }
}
