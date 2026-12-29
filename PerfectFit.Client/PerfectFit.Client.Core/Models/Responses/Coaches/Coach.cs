using PerfectFit.Client.Core.Models.Responses.Accounts;
using PerfectFit.Client.Core.Models.Responses.MealPlans;
using PerfectFit.Client.Core.Models.Responses.WorkoutPlans;

namespace PerfectFit.Client.Core.Models.Responses.Coaches;

public sealed class Coach
{
    public Guid CoachID { get; set; }

    public PersonalInformation PersonalInformation { get; set; } = new();

    public Anthropometry Anthropometry { get; set; } = new();

    public List<MealPlan> PreferredMealPlans { get; set; } = [];

    public List<WorkoutPlan> PreferredWorkoutPlans { get; set; } = [];

    public double AverageRatings { get; set; }

    public static Coach Flatten(Unflattened.Coach coach) => new()
    {
        CoachID = coach.CoachID,
        PersonalInformation = coach.PersonalInformation ?? new PersonalInformation(),
        Anthropometry = coach.Anthropometry ?? new Anthropometry(),
        PreferredMealPlans = coach.PreferredMealPlans?.Where(e => e.MealPlan is not null).Select(e => e.MealPlan!).ToList() ?? [],
        PreferredWorkoutPlans = coach.PreferredWorkoutPlans?.Where(e => e.WorkoutPlan is not null).Select(e => WorkoutPlan.Flatten(e.WorkoutPlan!)).ToList() ?? [],
        AverageRatings = coach.AverageRatings
    };
}
