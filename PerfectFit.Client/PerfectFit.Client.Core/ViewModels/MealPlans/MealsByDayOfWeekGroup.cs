using PerfectFit.Client.Core.Models.Responses.MealPlans;

namespace PerfectFit.Client.Core.ViewModels.MealPlans;

public sealed class MealsByDayOfWeekGroup(DayOfWeek dayOfWeek, IReadOnlyList<Meal> meals)
{
    public DayOfWeek DayOfWeek { get; } = dayOfWeek;

    public string ShortLabel { get; } = dayOfWeek switch
    {
        DayOfWeek.Sunday => "Su",
        DayOfWeek.Monday => "Mo",
        DayOfWeek.Tuesday => "Tu",
        DayOfWeek.Wednesday => "We",
        DayOfWeek.Thursday => "Th",
        DayOfWeek.Friday => "Fr",
        DayOfWeek.Saturday => "Sa",
        _ => dayOfWeek.ToString()[..2]
    };

    public string FullLabel { get; } = dayOfWeek.ToString();

    public IReadOnlyList<Meal> Meals { get; } = meals;

    public double TotalCalories => Meals.Sum(m => m.TotalCalories);
}
