using PerfectFit.API.Models.Attributes;

using static PerfectFit.API.Constants.DataAnnotationConstants;

namespace PerfectFit.API.Models.Requests.Account
{
    public class AddAnthropometryRequest
    {
        [NotNegativeOrZero(ErrorMessage = HEIGHT_INVALID_ERROR_MESSAGE)]
        public float Height { get; set; }

        [NotNegativeOrZero(ErrorMessage = WEIGHT_INVALID_ERROR_MESSAGE)]
        public float Weight { get; set; }
    }
}
