using PerfectFit.Domain.Entities.Accounts;
using PerfectFit.Domain.Entities.MealPlans;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.Domain.Entities.Ratings
{
    public class MealPlanRating : Rating
    {
        private MealPlanRating() : base() { } // EF Core
        internal MealPlanRating(Guid accountID, int value) : base(accountID, value) { }

        public static implicit operator MealPlanRating((Guid accountID, int value) mealPlanRating)
            => new(mealPlanRating.accountID, mealPlanRating.value);

        public static MealPlanRating Empty
            => new(Guid.Empty, 0);
    }
}
