using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Linq;
using System.Threading.Tasks;

namespace PerfectFit.API.Models.Attributes
{
    public sealed class MealType : ValidationAttribute
    {
        public override bool IsValid(object value)
        {
            return (value is int num) && ((num & -4) == 0);
        }
    }
}
