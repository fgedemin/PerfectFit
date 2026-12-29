using System.Collections.ObjectModel;
using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Features.Workouts;
using PerfectFit.Client.Core.Models.Responses.WorkoutPlans;

namespace PerfectFit.Client.Core.ViewModels.Workouts;

public sealed partial class WorkoutPlanViewModel(ISender sender, INavigationService navigation, INotifier notifier, ILoadingService loading) : ViewModelBase(sender, navigation, notifier, loading), INavigationAware
{
    [ObservableProperty]
    public partial ObservableCollection<WorkoutPlan> WorkoutPlans { get; set; } = [];

    [ObservableProperty]
    public partial bool HasData { get; set; }

    [ObservableProperty]
    public partial bool HasSelectedCoach { get; set; } = true;

    [ObservableProperty]
    [NotifyCanExecuteChangedFor(nameof(ViewWorkoutPlanDetailsCommand))]
    [NotifyCanExecuteChangedFor(nameof(StartWorkoutSessionCommand))]
    public partial WorkoutPlan? SelectedWorkoutPlan { get; set; }

    Task INavigationAware.OnNavigatedToAsync(CancellationToken _)
    {
        return LoadWorkoutPlansCommand.ExecuteAsync(null);
    }

    [RelayCommand]
    private void WorkoutPlanSelected(WorkoutPlan? workoutPlan)
    {
        SelectedWorkoutPlan = workoutPlan;
    }

    [RelayCommand]
    private async Task LoadWorkoutPlansAsync()
    {
        CurrentState = ViewLoadState.Loading;

        var ok = await ExecuteSafeAsync(
            async () =>
            {
                var result = await Sender.Send(new GetWorkoutPlansQuery());
                HasSelectedCoach = result.HasSelectedCoach;
                WorkoutPlans = [with(result.Plans)];
                HasData = WorkoutPlans is { Count: > 0 };

                if (!HasSelectedCoach)
                {
                    ErrorMessage = "Select a coach first to unlock preferred workout plans.";
                }
            },
            showOverlay: false,
            setErrorState: true);

        if (ok)
        {
            CurrentState = HasSelectedCoach && HasData ? ViewLoadState.Success : ViewLoadState.Empty;
        }
    }

    private bool HasSelection()
    {
        return SelectedWorkoutPlan is not null;
    }

    [RelayCommand(CanExecute = nameof(HasSelection))]
    private async Task ViewWorkoutPlanDetailsAsync()
    {
        if (SelectedWorkoutPlan is null)
        {
            return;
        }

        await Navigation.PushAsync<WorkoutPlanDetailsViewModel, WorkoutPlan>(SelectedWorkoutPlan);
    }

    [RelayCommand(CanExecute = nameof(HasSelection))]
    private async Task StartWorkoutSessionAsync()
    {
        if (SelectedWorkoutPlan is null)
        {
            return;
        }

        await Navigation.PushAsync<WorkoutSessionViewModel, WorkoutPlan>(SelectedWorkoutPlan);
    }
}
