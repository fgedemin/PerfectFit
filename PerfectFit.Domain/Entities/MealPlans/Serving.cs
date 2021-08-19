using PerfectFit.Domain.Common;
using PerfectFit.Domain.Entities.Foods;
using System;
using System.Collections.Generic;

namespace PerfectFit.Domain.Entities.MealPlans
{
    public class Serving : Value<Serving>
    {
        public Food? Food { get; private set; }
        public int Amount { get; private set; }

        private Serving() { } // EF Core

        protected override IEnumerable<object> GetEqualityComponents()
        {
            yield return Food;
            yield return Amount;
        }
    }
}
