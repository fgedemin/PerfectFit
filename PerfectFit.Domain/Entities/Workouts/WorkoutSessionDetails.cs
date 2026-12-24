using Ardalis.GuardClauses;
using PerfectFit.Domain.Common;
using System;
using System.Collections.Generic;

namespace PerfectFit.Domain.Entities.Workouts
{
    public class WorkoutSessionDetails : Value<WorkoutSessionDetails>
    {
        public WorkoutRoutine WorkoutRoutine { get; }
        public int Duration { get; }

        private WorkoutSessionDetails() { }
        public WorkoutSessionDetails(WorkoutRoutine workoutRoutine, int duration)
        {
            WorkoutRoutine = Guard.Against.Null(workoutRoutine, nameof(WorkoutRoutine));
            Duration = Guard.Against.Negative(duration, nameof(duration));
        }

        protected override IEnumerable<object> GetEqualityComponents()
        {
            yield return WorkoutRoutine;
            yield return Duration;
        }

        public static WorkoutSessionDetails Empty
            => new(MainWorkoutRoutine.Empty, 0);
    }
}
