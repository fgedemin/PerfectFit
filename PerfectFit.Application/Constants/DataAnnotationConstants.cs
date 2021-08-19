using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.Application.Constants
{
    internal static class DataAnnotationConstants
    {
        public const string EMAIL_ADDRESS_REQUIRED_ERROR_MESSAGE = "E-Mail Address is Required!";
        public const string EMAIL_ADDRESS_FORMAT_ERROR_MESSAGE = "Invalid E-Mail Address!";
        public const string EMAIL_ADDRESS_MAX_LENGTH_ERROR_MESSAGE = "E-Mail Address length should be maximum of 256 characters!";
        public const int EMAIL_ADDRESS_MAX_LENGTH = 256;

        public const string PASSWORD_REQUIRED_ERROR_MESSAGE = "Password is Required!";
        public const string PASSWORD_MAX_LENGTH_ERROR_MESSAGE = "Password length should be maximum of 32 characters!";
        public const string PASSWORD_MIN_LENGTH_ERROR_MESSAGE = "Password length should be minimum of 8 characters!";
        public const string PASSWORDS_DO_NOT_MATCH_ERROR_MESSAGE = "Password and Confirm password do not match!";
        public const int PASSWORD_MAX_LENGTH = 32;
        public const int PASSWORD_MIN_LENGTH = 8;

        public const string NAME_REQUIRED_ERROR_MESSAGE = "Name is Required!";
        public const string GENDER_REQUIRED_ERROR_MESSAGE = "Gender is Required!";
        public const string GENDER_INVALID_ERROR_MESSAGE = "Invalid Gender!";
        public const string BIRTH_DATE_REQUIRED_ERROR_MESSAGE = "Birth Date is Required!";
        public const string BIRTH_DATE_INVALID_ERROR_MESSAGE = "Birth Date should not be today's Date!";

        public const string HEIGHT_INVALID_ERROR_MESSAGE = "Height is zero or negative!";
        public const string WEIGHT_INVALID_ERROR_MESSAGE = "Weight is zero or negative!";
    }
}
