using System.ComponentModel.DataAnnotations;

namespace PerfectFit.API.Models.Attributes
{
    public sealed class GenderFormat : ValidationAttribute
    {
        public override bool IsValid(object value)
        {
            const string validGenderCharacters = "MmFf";

            return value is char gender && validGenderCharacters.Contains(gender);
        }
    }
}
