using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Linq;
using System.Text;
using System.Text.RegularExpressions;
using System.Threading.Tasks;

namespace PerfectFit.Application.Models.Attributes
{
    public sealed class PasswordFormat : ValidationAttribute
    {
        protected override ValidationResult IsValid(object value, ValidationContext validationContext)
        {
            if (value is not string password)
                return new ValidationResult("Invalid Password Type!");
            
            var digits = new Regex(@"[0-9]+");
            var characters = new Regex(@"[A-Z]+");

            if (!digits.IsMatch(password))
                return new ValidationResult("Password does not contain any digits");

            if (!characters.IsMatch(password))
                return new ValidationResult("Password does not contain any characters!");

            return ValidationResult.Success;
        }
    }
}
