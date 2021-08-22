using Ardalis.GuardClauses;
using PerfectFit.Domain.Entities.Accounts;
using PerfectFit.Domain.Entities.MealPlans;
using System;

namespace PerfectFit.Domain.Entities.Activities
{
    public class MealActivity : Activity
    {
        public Meal Meal { get; private set; }

        private MealActivity() { } // EF Core
        internal MealActivity(Meal meal)
        {
            Meal = Guard.Against.Null(meal, nameof(meal));
            DateRecorded = DateTime.Now;
        }
    }
}
