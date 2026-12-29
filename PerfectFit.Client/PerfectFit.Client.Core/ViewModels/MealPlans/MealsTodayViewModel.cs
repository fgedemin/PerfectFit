using System.Collections.ObjectModel;
using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Features.MealPlans;
using PerfectFit.Client.Core.Models.Responses.MealPlans;

namespace PerfectFit.Client.Core.ViewModels.MealPlans;

public sealed partial class MealsTodayViewModel(ISender sender, INavigationService navigation, INotifier notifier, ILoadingService loading) : ViewModelBase(sender, navigation, notifier, loading), INavigationAware
{
    [ObservableProperty]
    public partial ObservableCollection<MarkedMeal> MarkedMeals { get; set; } = [];

    [ObservableProperty]
    public partial int CompletedCount { get; set; }

    [ObservableProperty]
    public partial int TotalCount { get; set; }

    [ObservableProperty]
    public partial double ConsumedCalories { get; set; }

    [ObservableProperty]
    public partial double TotalCalories { get; set; }

    [ObservableProperty]
    public partial string ProgressSummary { get; set; } = "0 / 0 meals";

    Task INavigationAware.OnNavigatedToAsync(CancellationToken _)
    {
        return LoadMealsTodayAsync(forceRefresh: false);
    }

    [RelayCommand]
    private async Task ToggleMealAsync(MarkedMeal? item)
    {
        if (item?.Meal is null)
        {
            return;
        }

        var markTaken = item.IsChecked is false;

        var ok = await ExecuteSafeAsync(
            async () =>
            {
                await Sender.Send(new ToggleMealTodayCommand(item.Meal.MealType, markTaken));
            },
            loadingMessage: markTaken ? "Recording meal..." : "Removing meal...");

        if (ok)
        {
            await LoadMealsTodayAsync(forceRefresh: true);
        }
    }

    [RelayCommand]
    private async Task ViewMealAsync(MarkedMeal? item)
    {
        if (item?.Meal is null)
        {
            return;
        }

        await Navigation.PushAsync<MealDetailsViewModel, Meal>(item.Meal);
    }

    private async Task LoadMealsTodayAsync(bool forceRefresh)
    {
        CurrentState = ViewLoadState.Loading;

        var ok = await ExecuteSafeAsync(
            async () =>
            {
                var result = await Sender.Send(new GetMealsTodayQuery(forceRefresh));
                var meals = result?.MarkedMeals ?? [];
                MarkedMeals = [with(meals)];
                UpdateStats(meals);
            },
            showOverlay: false,
            setErrorState: true);

        if (ok)
        {
            CurrentState = ViewLoadState.None;
        }
    }

    private void UpdateStats(List<MarkedMeal> meals)
    {
        TotalCount = meals.Count;
        CompletedCount = meals.Count(m => m.IsChecked);
        TotalCalories = meals.Sum(m => m.Meal?.TotalCalories ?? 0);
        ConsumedCalories = meals.Where(m => m.IsChecked).Sum(m => m.Meal?.TotalCalories ?? 0);
        ProgressSummary = $"{CompletedCount} / {TotalCount} meals · {ConsumedCalories:F0} / {TotalCalories:F0} kcal";
    }
}
