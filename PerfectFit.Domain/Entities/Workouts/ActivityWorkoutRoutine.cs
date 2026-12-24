using PerfectFit.Domain.Entities.Workouts.Enums;

namespace PerfectFit.Domain.Entities.Workouts
{
    public abstract class ActivityWorkoutRoutine : WorkoutRoutine
    {
        public Workout Workout { get; private set; }

        protected ActivityWorkoutRoutine() : base() { }
    }
}
