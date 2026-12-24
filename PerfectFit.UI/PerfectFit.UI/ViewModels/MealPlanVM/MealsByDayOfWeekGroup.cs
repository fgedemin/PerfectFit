using PerfectFit.UI.Models.Responses.MealPlans;
using System;
using System.Collections.Generic;
using System.Text;

namespace PerfectFit.UI.ViewModels
{
    public class MealsByDayOfWeekGroup
    {
        public DayOfWeek DayOfWeek { get; set; }
        public IEnumerable<Meal> Meals { get; set; }

        public MealsByDayOfWeekGroup()
        {
            Meals = new List<Meal>();
        }

        public MealsByDayOfWeekGroup(DayOfWeek dayOfWeek, IEnumerable<Meal> meals)
        {
            DayOfWeek = dayOfWeek;
            Meals = meals;
        }
    }
}
