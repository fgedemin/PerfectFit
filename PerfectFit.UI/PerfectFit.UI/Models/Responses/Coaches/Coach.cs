using PerfectFit.UI.Models.Responses.Accounts;
using PerfectFit.UI.Models.Responses.MealPlans;
using PerfectFit.UI.Models.Responses.WorkoutPlans;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Text.Json.Serialization;

namespace PerfectFit.UI.Models.Responses.Coaches
{
    public class Coach
    {
        public Guid CoachID { get; set; }

        public PersonalInformation PersonalInformation { get; set; }

        public Anthropometry Anthropometry { get; set; }

        public List<MealPlan> PreferredMealPlans { get; set; }

        public List<WorkoutPlan> PreferredWorkoutPlans { get; set; }

        public double AverageRatings { get; set; }

        public static Coach Flatten(Unflattened.Coach coach)
        {
            return new Coach
            {
                CoachID = coach.CoachID,
                PersonalInformation = coach.PersonalInformation,
                Anthropometry = coach.Anthropometry,
                PreferredMealPlans = coach.PreferredMealPlans.Select(e => e.MealPlan).ToList(),
                PreferredWorkoutPlans = coach.PreferredWorkoutPlans.Select(e => WorkoutPlan.Flatten(e.WorkoutPlan)).ToList(),
                AverageRatings = coach.AverageRatings
            };
        }
    }
}
