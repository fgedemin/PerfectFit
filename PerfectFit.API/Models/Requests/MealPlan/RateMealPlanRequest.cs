using PerfectFit.API.Models.Attributes;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;

namespace PerfectFit.API.Models.Requests.MealPlan
{
    public class RateMealPlanRequest
    {
        [Rating(ErrorMessage = "Acceptable Rating Value is 1 to 5!")]
        public int Value { get; set; }
    }
}
