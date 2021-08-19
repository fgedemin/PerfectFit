using PerfectFit.API.Models.Attributes;
using System;
using System.ComponentModel.DataAnnotations;

using static PerfectFit.API.Constants.DataAnnotationConstants;

namespace PerfectFit.API.Models.Requests.Account
{
    public class UpdatePersonalInformationRequest
    {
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
