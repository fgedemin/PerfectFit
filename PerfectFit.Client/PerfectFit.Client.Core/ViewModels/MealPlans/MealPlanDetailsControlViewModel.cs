using System.Collections.ObjectModel;
using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Models.Responses.MealPlans;

namespace PerfectFit.Client.Core.ViewModels.MealPlans;

public sealed partial class DayTabItem(MealsByDayOfWeekGroup group, bool isSelected) : ObservableObject
{
    public DayOfWeek DayOfWeek { get; } = group.DayOfWeek;
    public string ShortLabel { get; } = group.ShortLabel;
    public MealsByDayOfWeekGroup Group { get; } = group;

    [ObservableProperty]
    public partial bool IsSelected { get; set; } = isSelected;
}

public sealed partial class MealPlanDetailsControlViewModel(INavigationService navigation) : ObservableObject
{
    [ObservableProperty]
    public partial MealPlan MealPlan { get; set; } = new();

    [ObservableProperty]
    public partial ObservableCollection<MealsByDayOfWeekGroup> GroupedMeals { get; set; } = [];

    [ObservableProperty]
    public partial ObservableCollection<DayTabItem> DayTabs { get; set; } = [];

    [ObservableProperty]
    public partial MealsByDayOfWeekGroup? SelectedDayGroup { get; set; }

    [ObservableProperty]
    public partial ObservableCollection<Meal> SelectedDayMeals { get; set; } = [];

    [ObservableProperty]
    public partial string SelectedDayHeader { get; set; } = string.Empty;

    public void SetMealPlan(MealPlan? plan)
    {
        MealPlan = plan ?? new MealPlan();

        var groups = (MealPlan.Meals ?? [])
            .GroupBy(e => e.DayOfWeek)
            .Select(g => new MealsByDayOfWeekGroup(g.Key, g.OrderBy(m => m.MealType).ToList()))
            .OrderBy(g => g.DayOfWeek)
            .ToList();

        GroupedMeals = new ObservableCollection<MealsByDayOfWeekGroup>(groups);

        var today = DateTime.Today.DayOfWeek;
        var initial = groups.FirstOrDefault(g => g.DayOfWeek == today) ?? groups.FirstOrDefault();

        DayTabs = new ObservableCollection<DayTabItem>(
            groups.Select(g => new DayTabItem(g, initial is not null && g.DayOfWeek == initial.DayOfWeek)));

        ApplySelectedDay(initial);
    }

    [RelayCommand]
    private void SelectDay(DayTabItem? tab)
    {
        if (tab is null)
        {
            return;
        }

        foreach (var item in DayTabs)
        {
            item.IsSelected = item.DayOfWeek == tab.DayOfWeek;
        }

        ApplySelectedDay(tab.Group);
    }

    [RelayCommand]
    private async Task ViewMealAsync(Meal? meal)
    {
        if (meal is null)
        {
            return;
        }

        await navigation.PushAsync<MealDetailsViewModel, Meal>(meal);
    }

    private void ApplySelectedDay(MealsByDayOfWeekGroup? group)
    {
        SelectedDayGroup = group;
        SelectedDayMeals = group is null
            ? []
            : new ObservableCollection<Meal>(group.Meals);
        SelectedDayHeader = group is null
            ? "No meals scheduled"
            : $"{group.FullLabel} · {group.TotalCalories:F0} kcal";
    }
}
