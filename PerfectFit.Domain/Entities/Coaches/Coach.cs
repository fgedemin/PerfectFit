using PerfectFit.Domain.Common;
using PerfectFit.Domain.Entities.Accounts;
using PerfectFit.Domain.Entities.MealPlans;
using PerfectFit.Domain.Entities.Ratings;
using PerfectFit.Domain.Entities.Shared;
using System;
using System.Collections.Generic;
using System.Linq;

namespace PerfectFit.Domain.Entities.Coaches
{
    public class Coach : Entity
    {
        // TODO: Workout Preferences
        private readonly List<CoachRating> ratings;

        public PersonalInformation PersonalInformation { get; private set; }
        public Anthropometry Anthropometry { get; private set; }
        public IReadOnlyCollection<MealPlan> PreferredMealPlans { get; private set; }
        public IReadOnlyCollection<CoachRating> Ratings => ratings.AsReadOnly();

        private Coach() // EF Core
        {
            ratings = new();
        }

        public void AddRating(Guid accountID, int value)
        {
            if (ratings.Any(e => e.AccountID == accountID))
                throw new ArgumentException(
                    message: "Account already rated this Coach!",
                    paramName: nameof(accountID));

            ratings.Add(new(accountID, value));
        }
    }
}
