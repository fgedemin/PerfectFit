using Ardalis.GuardClauses;
using PerfectFit.Domain.Common;
using PerfectFit.Domain.Entities.Accounts;
using PerfectFit.Domain.Entities.MealPlans;
using PerfectFit.Domain.Entities.Workouts;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.Domain.Entities.Activities
{
    public class Activity : Entity
    {
        public DateTime DateRecorded { get; protected set; }

        internal Activity() { }

        public static implicit operator Activity(Meal meal)
            => new MealActivity(meal);

        public static implicit operator Activity(WorkoutSession workoutSession)
            => new WorkoutSessionActivity(workoutSession);
    }
}
