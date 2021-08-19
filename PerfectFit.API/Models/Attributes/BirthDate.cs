using System;
using System.ComponentModel.DataAnnotations;

namespace PerfectFit.API.Models.Attributes
{
    public sealed class BirthDate : ValidationAttribute
    {
        public override bool IsValid(object value)
        {
            return value is DateTime birthDate &&
                birthDate.Date < DateTime.Now.Date;
        }
    }
}
