using PerfectFit.Domain.Common;
using PerfectFit.Domain.Entities.Accounts;
using PerfectFit.Domain.Entities.Coaches;
using PerfectFit.Domain.Entities.Ratings;
using System;
using System.Collections.Generic;
using System.Linq;

namespace PerfectFit.Domain.Entities.MealPlans
{
    public class MealPlan : Entity
    {
        private readonly List<MealPlanRating> ratings;

        public string? ImageURL { get; private set; }
        public string Name { get; private set; }
        public string? Description { get; private set; }
        public IReadOnlyCollection<Meal> Meals { get; private set; }
        public IReadOnlyCollection<MealPlanRating> Ratings => ratings.AsReadOnly();

        private MealPlan() // EF Core
        {
            ratings = new();
        }

        public void SetRating(Guid accountID, int value)
        {
            var index = ratings.FindIndex(e => e.AccountID == accountID);

            if (index != -1)
                ratings[index].Value = value;
            else
                ratings.Add(new(accountID, value));
        }

        public double TotalRatings
            => ratings.DefaultIfEmpty(MealPlanRating.Empty).Average(e => e.Value);

    }
}
