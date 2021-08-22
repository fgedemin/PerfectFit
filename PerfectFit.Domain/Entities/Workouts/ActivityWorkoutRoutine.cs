namespace PerfectFit.Domain.Entities.Workouts
{
    public class ActivityWorkoutRoutine : WorkoutRoutine
    {
        public Workout Workout { get; private set; }

        protected ActivityWorkoutRoutine() : base() { }
    }
}
