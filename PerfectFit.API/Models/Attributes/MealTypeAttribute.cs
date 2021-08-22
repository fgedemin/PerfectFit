using System.ComponentModel.DataAnnotations;

namespace PerfectFit.API.Models.Attributes
{
    public sealed class MealTypeAttribute : ValidationAttribute
    {
        public override bool IsValid(object value)
        {
            return (value is int num) && ((num & -4) == 0);
        }
    }
}
