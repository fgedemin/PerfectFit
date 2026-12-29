namespace PerfectFit.Client.Core.Models;

public sealed record GenderOption(string Name, char Code);

public enum ActivityType
{
    Meal = 0,
    Workout = 1
}

public enum MealType
{
    Breakfast = 0,
    Lunch = 1,
    Snack = 2,
    Dinner = 3
}

public enum RoutineType
{
    Rest = 0,
    Warmup = 1,
    Main = 2
}
