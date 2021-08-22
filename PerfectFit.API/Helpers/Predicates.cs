using PerfectFit.Domain.Entities.Accounts;
using PerfectFit.Domain.Entities.Activities;
using PerfectFit.Domain.Entities.Foods;
using PerfectFit.Domain.Entities.MealPlans;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Linq.Expressions;

namespace PerfectFit.API.Helpers
{
    public class Predicates
    {
        public static Expression<Func<MealPlan, IEnumerable<Meal>>> MealToday()
        {
            var today = GetDateToday();

            return e => e.Meals.Where(e => e.DayOfWeek == today.DayOfWeek);
        }

        public static Expression<Func<Account, IEnumerable<Activity>>> ActivitiesToday()
        {
            var today = GetDateToday();

            return e => e.Activities.Where(e => e.DateRecorded.Date == today);
        }

        public static Expression<Func<Food, bool>> SearchFood(string search)
        {
            search = search?.Trim();
            return e => e.Name.Contains(search);
        }

        private static DateTime GetDateToday()
            => DateTime.Today;
    }
}
