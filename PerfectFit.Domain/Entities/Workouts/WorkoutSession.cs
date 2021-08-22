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
            => details.Where(e => e.WorkoutRoutine is MainWorkoutRoutine mwr && e.Duration >= mwr.Duration)
            .DefaultIfEmpty(WorkoutSessionDetails.Empty)
            .Sum(e => (e.WorkoutRoutine as MainWorkoutRoutine).CaloriesBurned);

        private WorkoutSession() { }

        public WorkoutSession(List<WorkoutSessionDetails> details = null)
        {
            this.details = details != null && details.Any() ? details : new();
        }
    }
}
