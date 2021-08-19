using PerfectFit.API.Models.Attributes;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;

namespace PerfectFit.API.Models.Requests.MealPlan
{
    public class MealTodayRequest
    {
        [MealType(ErrorMessage = "Invalid Meal Type!")]
        public int MealType { get; set; }
    }
}
