using System.ComponentModel.DataAnnotations;

namespace PerfectFit.API.Models.Attributes
{
    public sealed class RatingAttribute : ValidationAttribute
    {
        public override bool IsValid(object value)
        {
            return value is int num && num > 0 && num <= 5;
        }
    }
}
