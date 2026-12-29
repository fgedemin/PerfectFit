using System.Collections.ObjectModel;
using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Features.Account;
using PerfectFit.Client.Core.Models.Responses.Activities;

namespace PerfectFit.Client.Core.ViewModels.Dashboard;

public sealed partial class ActivityViewModel(ISender sender, INavigationService navigation, INotifier notifier, ILoadingService loading) : ViewModelBase(sender, navigation, notifier, loading), INavigationAware
{
    [ObservableProperty]
    public partial ObservableCollection<Activity> Activities { get; set; } = [];

    [ObservableProperty]
    public partial DateTime ActivityDate { get; set; } = DateTime.Today;

    [ObservableProperty]
    public partial bool HasData { get; set; }

    Task INavigationAware.OnNavigatedToAsync(CancellationToken _)
    {
        return ViewActivitiesCommand.ExecuteAsync(null);
    }

    [RelayCommand]
    private async Task ViewActivitiesAsync()
    {
        CurrentState = ViewLoadState.Loading;

        var ok = await ExecuteSafeAsync(
            async () =>
            {
                var date = DateOnly.FromDateTime(ActivityDate);
                var list = await Sender.Send(new GetActivitiesQuery(date));
                Activities = [with(list)];
                HasData = Activities is { Count: > 0 };
            },
            showOverlay: false,
            setErrorState: true);

        if (ok)
        {
            CurrentState = ViewLoadState.None;
        }
    }
}
