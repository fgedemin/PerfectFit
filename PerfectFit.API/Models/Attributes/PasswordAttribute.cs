using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Linq;
using System.Text.RegularExpressions;

namespace PerfectFit.API.Models.Attributes
{
    public sealed class PasswordAttribute : ValidationAttribute
    {
        protected override ValidationResult IsValid(object value, ValidationContext validationContext)
        {
            if (value is not string password)
                return new ValidationResult("Invalid Password Type!");

            var digits = new Regex(@"[0-9]+");
            var upperChar = new Regex(@"[A-Z]+");
            var lowerChar = new Regex(@"[a-z]+");

            if (!digits.IsMatch(password))
                return new ValidationResult("Password does not contain any digits");

            if (!upperChar.IsMatch(password))
                return new ValidationResult("Password does not contain any Uppercase Characters!");

            if (!lowerChar.IsMatch(password))
                return new ValidationResult("Password does not contain any Lowercase Characters!");

            return ValidationResult.Success;
        }
    }
}
