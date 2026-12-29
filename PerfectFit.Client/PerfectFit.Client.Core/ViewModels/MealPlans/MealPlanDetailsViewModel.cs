using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Features.MealPlans;
using PerfectFit.Client.Core.Models.Responses.MealPlans;

namespace PerfectFit.Client.Core.ViewModels.MealPlans;

public sealed partial class MealPlanDetailsViewModel(ISender sender, INavigationService navigation, INotifier notifier, ILoadingService loading, MealPlanDetailsControlViewModel details) : ViewModelBase(sender, navigation, notifier, loading), INavigationAware<MealPlanDetailsParameter>
{
    [ObservableProperty]
    public partial MealPlan MealPlan { get; set; } = new();

    [ObservableProperty]
    [NotifyCanExecuteChangedFor(nameof(SelectMealPlanCommand))]
    public partial bool IsNotSelected { get; set; } = true;

    public MealPlanDetailsControlViewModel Details { get; } = details;

    Task INavigationAware<MealPlanDetailsParameter>.OnNavigatedToAsync(MealPlanDetailsParameter parameter, CancellationToken _)
    {
        MealPlan = parameter.MealPlan;
        Details.SetMealPlan(parameter.MealPlan);
        IsNotSelected = (parameter.SelectedMealPlanId.HasValue && parameter.SelectedMealPlanId.Value == parameter.MealPlan.MealPlanID) is false;
        
        return Task.CompletedTask;
    }

    private bool CanSelectMealPlan()
    {
        return IsNotSelected;
    }

    [RelayCommand(CanExecute = nameof(CanSelectMealPlan))]
    private async Task SelectMealPlanAsync()
    {
        var ok = await ExecuteSafeAsync(
            async () =>
            {
                await Sender.Send(new SelectMealPlanCommand(MealPlan.MealPlanID));
            },
            loadingMessage: "Selecting Meal Plan...");

        if (ok)
        {
            await Notifier.ShowAsync("Meal plan selected.", NotifierKind.Success);
            await Navigation.PopAsync();
        }
    }
}
