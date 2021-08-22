using PerfectFit.Domain.Entities.Accounts;
using PerfectFit.Domain.Entities.Coaches;
using System;
using System.Collections.Generic;

namespace PerfectFit.Domain.Entities.Ratings
{
    public class CoachRating : Rating
    {
        private CoachRating() : base() { } // EF Core
        internal CoachRating(Guid accountID, int value) : base(accountID, value) { }

        public static implicit operator CoachRating((Guid accountID, int value) coachRating)
            => new(coachRating.accountID, coachRating.value);

        public static CoachRating Empty
            => new(Guid.Empty, 0);
    }
}
