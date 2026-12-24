using Ardalis.GuardClauses;
using PerfectFit.Domain.Common;
using PerfectFit.Domain.Entities.Accounts;
using PerfectFit.Domain.Entities.Activities.Enums;
using PerfectFit.Domain.Entities.MealPlans;
using PerfectFit.Domain.Entities.Workouts;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.Domain.Entities.Activities
{
    public abstract class Activity : Entity
    {
        public DateTime DateRecorded { get; protected set; }
        public ActivityType ActivityType { get; private set; }

        protected Activity() { }

        public static implicit operator Activity(Meal meal)
            => new MealActivity(meal);

        public static implicit operator Activity(WorkoutSession workoutSession)
            => new WorkoutSessionActivity(workoutSession);
    }
}
