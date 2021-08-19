using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;

namespace PerfectFit.API.Models.Criterias
{
    [Flags]
    public enum MealPlanCriteria 
    { 
        None = 0, 
        IncludeMeals = 1, 
        FilterMealToday = 2, 
        IncludeMealContent = 4,
        IncludeRatings = 8
    }
}
