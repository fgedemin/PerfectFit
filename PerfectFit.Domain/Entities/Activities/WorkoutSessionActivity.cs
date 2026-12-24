using Ardalis.GuardClauses;
using PerfectFit.Domain.Entities.Workouts;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.Domain.Entities.Activities
{
    public class WorkoutSessionActivity : Activity
    {
        public WorkoutSession WorkoutSession { get; private set; }

        private WorkoutSessionActivity() { }
        public WorkoutSessionActivity(WorkoutSession workoutSession)
        {
            WorkoutSession = Guard.Against.Null(workoutSession, nameof(WorkoutSession));
            DateRecorded = DateTime.Now;
        }
    }
}
