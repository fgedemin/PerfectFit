using PerfectFit.API.Models.Attributes;

using static PerfectFit.API.Constants.DataAnnotationConstants;

namespace PerfectFit.API.Models.Requests.Account
{
    public class AddAnthropometryModel
    {
        [NaturalNumber(ErrorMessage = HEIGHT_INVALID_ERROR_MESSAGE)]
        public float Height { get; set; }

        [NaturalNumber(ErrorMessage = WEIGHT_INVALID_ERROR_MESSAGE)]
        public float Weight { get; set; }
    }
}
