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
        private readonly List<CoachRating> ratings;

        public PersonalInformation PersonalInformation { get; private set; }
        public Anthropometry Anthropometry { get; private set; }
        public IReadOnlyCollection<PreferredMealPlan> PreferredMealPlans { get; private set; }
        public IReadOnlyCollection<PreferredWorkoutPlan> PreferredWorkoutPlans { get; private set; }
        public IReadOnlyCollection<CoachRating> Ratings => ratings.AsReadOnly();

        public string? ImageURL { get; private set; }

        private Coach() // EF Core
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
            => ratings.DefaultIfEmpty(CoachRating.Empty).Average(e => e.Value);
    }
}
