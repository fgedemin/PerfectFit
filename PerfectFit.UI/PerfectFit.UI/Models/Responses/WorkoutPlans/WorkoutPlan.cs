using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;

namespace PerfectFit.UI.Models.Responses.WorkoutPlans
{
    public class WorkoutPlan
    {
        public Guid WorkoutPlanID { get; set; }
        public string Name { get; set; }
        public string ImageLink { get; set; }
        public List<WorkoutRoutine> WorkoutRoutines { get; set; }

        public static WorkoutPlan Flatten(Unflattened.WorkoutPlan workoutPlan)
        {
            return new WorkoutPlan
            {
                WorkoutPlanID = workoutPlan.WorkoutPlanID,
                Name = workoutPlan.Name,
                ImageLink = workoutPlan.ImageLink,
                WorkoutRoutines = workoutPlan.WorkoutRoutines.Select(e => e.WorkoutRoutine).ToList()
            };
        }
    }
}
