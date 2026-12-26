using CommunityToolkit.Mvvm.ComponentModel;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Models.Responses.MealPlans;

namespace PerfectFit.Client.Core.ViewModels.MealPlans;

public sealed partial class MealDetailsViewModel : ObservableObject, INavigationAware<Meal>
{
    [ObservableProperty]
    public partial Meal Meal { get; set; } = new();

    public Task OnNavigatedToAsync(Meal parameter, CancellationToken ct = default)
    {
        Meal = parameter ?? new Meal();
        return Task.CompletedTask;
    }
}
