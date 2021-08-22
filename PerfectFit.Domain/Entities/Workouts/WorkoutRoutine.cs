using PerfectFit.Domain.Common;

namespace PerfectFit.Domain.Entities.Workouts
{
    public abstract class WorkoutRoutine : Entity
    {
        public int Duration { get; private set; }

        protected WorkoutRoutine() { }
    }
}
