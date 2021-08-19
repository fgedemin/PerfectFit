using Ardalis.GuardClauses;
using PerfectFit.Domain.Common;
using PerfectFit.Domain.Entities.Accounts;
using PerfectFit.Domain.Entities.MealPlans;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.Domain.Entities.CalorieTrackers
{
    public class CalorieTracker : Entity
    {
        public DateTime DateRecorded { get; protected set; }

        internal CalorieTracker() { }

        public static implicit operator CalorieTracker(Meal meal)
            => new MealCalorieTracker(meal);
    }
}
