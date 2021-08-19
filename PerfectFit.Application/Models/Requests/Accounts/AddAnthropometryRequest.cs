using PerfectFit.Application.Models.Attributes;

using static PerfectFit.Application.Constants.DataAnnotationConstants;

namespace PerfectFit.Application.Models.Requests.Accounts
{
    public class AddAnthropometryRequest
    {
        [NotNegativeOrZero(ErrorMessage = HEIGHT_INVALID_ERROR_MESSAGE)]
        public float Height { get; set; }

        [NotNegativeOrZero(ErrorMessage = WEIGHT_INVALID_ERROR_MESSAGE)]
        public float Weight { get; set; }
    }
}
