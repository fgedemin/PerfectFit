using PerfectFit.Domain.Common;
using PerfectFit.Domain.Entities.Workouts.Enums;

namespace PerfectFit.Domain.Entities.Workouts
{
    public abstract class WorkoutRoutine : Entity
    {
        public int Duration { get; private set; }
        public RoutineType RoutineType { get; private set; }
        protected WorkoutRoutine() { }
    }
}
