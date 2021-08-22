using PerfectFit.Domain.Entities.Workouts;
using System;

namespace PerfectFit.Domain.Entities.Coaches
{
    public class PreferredWorkoutPlan
    {
        public Guid CoachID { get; private set; }
        public WorkoutPlan WorkoutPlan { get; private set; }

        private PreferredWorkoutPlan() { }
    }
}
