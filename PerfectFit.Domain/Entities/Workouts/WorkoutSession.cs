using PerfectFit.Domain.Common;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.Domain.Entities.Workouts
{
    public class WorkoutSession : Entity
    {
        private readonly List<WorkoutSessionDetails> details;

        public IReadOnlyCollection<WorkoutSessionDetails> Details
            => details.AsReadOnly();

        public double CaloriesBurned
            => details.Where(e => e.WorkoutRoutine is MainWorkoutRoutine mwr)
            .DefaultIfEmpty(WorkoutSessionDetails.Empty)
            .Sum(e => (e.WorkoutRoutine as MainWorkoutRoutine).CaloriesBurned);

        public int TotalDuration
            => details.Sum(e => e.Duration);
        private WorkoutSession() { }

        public WorkoutSession(List<WorkoutSessionDetails> details = null)
        {
            this.details = details != null && details.Any() ? details : new();
        }

        public void AddWorkoutRoutine(WorkoutRoutine workoutRoutine, int duration)
        {
            details.Add(new WorkoutSessionDetails(workoutRoutine, duration));
        }
    }
}
