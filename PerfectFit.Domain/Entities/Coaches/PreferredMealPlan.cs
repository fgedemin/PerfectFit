using PerfectFit.Domain.Entities.MealPlans;
using System;

namespace PerfectFit.Domain.Entities.Coaches
{
    public class PreferredMealPlan
    {
        public Guid CoachID { get; private set; }
        public MealPlan MealPlan { get; private set; }

        private PreferredMealPlan() { }
    }
}
