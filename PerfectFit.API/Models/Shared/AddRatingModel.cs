using PerfectFit.API.Models.Attributes;

namespace PerfectFit.API.Models.Shared
{
    public class AddRatingModel
    {
        [Rating(ErrorMessage = "Acceptable Rating Value is 1 to 5!")]
        public int Value { get; set; }
    }
}
