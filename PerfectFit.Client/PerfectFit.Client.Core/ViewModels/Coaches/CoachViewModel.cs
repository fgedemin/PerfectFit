using System.Collections.ObjectModel;
using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Features.Coaches;
using PerfectFit.Client.Core.Models.Responses.Coaches;

namespace PerfectFit.Client.Core.ViewModels.Coaches;

public sealed record CoachDetailsParameter(Coach Coach, Guid? SelectedCoachId);

public sealed partial class CoachViewModel(ISender sender, INavigationService navigation, INotifier notifier, ILoadingService loading, SelectedCoachMiniViewModel selectedCoachMini) : ViewModelBase(sender, navigation, notifier, loading), INavigationAware
{
    [ObservableProperty]
    public partial ObservableCollection<Coach> Coaches { get; set; } = [];

    [ObservableProperty]
    public partial Coach? SelectedCoach { get; set; }

    public SelectedCoachMiniViewModel SelectedCoachMini { get; } = selectedCoachMini;

    Task INavigationAware.OnNavigatedToAsync(CancellationToken ct)
    {
        return LoadCoachesCommand.ExecuteAsync(null);
    }

    [RelayCommand]
    private async Task LoadCoachesAsync()
    {
        CurrentState = ViewLoadState.Loading;

        var ok = await ExecuteSafeAsync(
            async () =>
            {
                var coaches = await Sender.Send(new GetCoachesQuery());
                var selected = await Sender.Send(new GetSelectedCoachQuery());

                Coaches = [with(coaches)];
                SelectedCoach = selected;
                SelectedCoachMini.SetSelectedCoach(selected);
            },
            showOverlay: false,
            setErrorState: true);

        if (ok)
        {
            CurrentState = Coaches is { Count: > 0 } ? ViewLoadState.Success: ViewLoadState.Empty;
        }
    }

    [RelayCommand]
    private async Task ViewCoachDetailsAsync(Coach? coach)
    {
        if (coach is null)
        {
            return;
        }

        await Navigation.PushAsync<CoachDetailsViewModel, CoachDetailsParameter>(new CoachDetailsParameter(coach, SelectedCoach?.CoachID));
    }
}
