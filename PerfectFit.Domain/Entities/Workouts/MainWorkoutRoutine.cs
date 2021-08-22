using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.Domain.Entities.Workouts
{
    public class MainWorkoutRoutine : ActivityWorkoutRoutine
    {
        public float CaloriesBurned { get; private set; }
        public int Sets { get; private set; }

        private MainWorkoutRoutine() : base() { }

        public static MainWorkoutRoutine Empty
            => new();
    }
}
