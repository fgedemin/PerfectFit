namespace PerfectFit.Client.Core.Caching;

internal static class CacheKeys
{
    public const string Account = "account:current";
    public const string MealPlans = "mealplans:all";
    public const string SelectedMealPlan = "mealplans:selected";
    public const string MealsTodayPrefix = "mealplans:today:";
    public const string Coaches = "coaches:all";
    public const string SelectedCoach = "coaches:selected";
    public const string WorkoutPlans = "workouts:plans";
    public const string ActivitiesPrefix = "account:activities:";

    public static string MealsToday(DateOnly date)
    {
        return $"{MealsTodayPrefix}{date:yyyy-MM-dd}";
    }

    public static string Activities(DateOnly date)
    {
        return $"{ActivitiesPrefix}{date:yyyy-MM-dd}";
    }
}
