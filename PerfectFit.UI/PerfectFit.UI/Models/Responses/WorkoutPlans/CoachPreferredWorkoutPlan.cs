using PerfectFit.UI.Models.Responses.Coaches.Unflattened;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Text.Json.Serialization;

namespace PerfectFit.UI.Models.Responses.WorkoutPlans
{
    public class CoachPreferredWorkoutPlan
    {
        public Guid CoachID { get; set; }

        public List<WorkoutPlan> WorkoutPlans { get; set; }

        public static CoachPreferredWorkoutPlan Flatten(Unflattened.CoachPreferredWorkoutPlan coachPreferredWorkoutPlan)
        {
            return new CoachPreferredWorkoutPlan
            {
                CoachID = coachPreferredWorkoutPlan.CoachID,
                WorkoutPlans = coachPreferredWorkoutPlan.WorkoutPlans.Select(e => WorkoutPlan.Flatten(e.WorkoutPlan)).ToList()
            };
        }
    }
}
