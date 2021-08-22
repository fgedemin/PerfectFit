using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.Domain.Entities.Workouts
{
    public class WorkoutRoutineOnPlan
    {
        public WorkoutRoutine WorkoutRoutine { get; private set; }

        private WorkoutRoutineOnPlan() { }
    }
}
