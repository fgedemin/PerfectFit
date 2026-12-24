using PerfectFit.Domain.Common;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.Domain.Entities.Workouts
{
    public class WorkoutPlan : Entity
    {
        public string Name { get; private set; }
        public string? ImageURL { get; private set; }
        public IReadOnlyCollection<WorkoutRoutineOnPlan> WorkoutRoutines { get; private set; }

        private WorkoutPlan() { }
     }
}
