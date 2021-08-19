using Ardalis.GuardClauses;
using PerfectFit.Domain.Entities.Accounts;
using PerfectFit.Domain.Entities.MealPlans;
using System;

namespace PerfectFit.Domain.Entities.CalorieTrackers
{
    public class MealCalorieTracker : CalorieTracker
    {
        public Meal Meal { get; private set; }

        private MealCalorieTracker() { } // EF Core
        internal MealCalorieTracker(Meal meal)
        {
            Meal = Guard.Against.Null(meal, nameof(meal));
            DateRecorded = DateTime.Now;
        }
    }
}
