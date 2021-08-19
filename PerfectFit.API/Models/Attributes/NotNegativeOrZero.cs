using System.ComponentModel.DataAnnotations;

namespace PerfectFit.API.Models.Attributes
{
    public sealed class NotNegativeOrZero : ValidationAttribute
    {
        public override bool IsValid(object value)
        {
            return value is float f && f > 0;
        }
    }
}
