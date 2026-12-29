using System.Collections.ObjectModel;
using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Features.Account;
using PerfectFit.Client.Core.Models.Responses.Accounts;

namespace PerfectFit.Client.Core.ViewModels.Dashboard;

public sealed partial class AnthropometriesViewModel(ISender sender, INavigationService navigation, INotifier notifier, ILoadingService loading) : ViewModelBase(sender, navigation, notifier, loading), INavigationAware<List<Anthropometry>>
{
    [ObservableProperty]
    public partial ObservableCollection<Anthropometry> AnthropometryList { get; set; } = [];

    [ObservableProperty]
    public partial bool HasData { get; set; }

    Task INavigationAware<List<Anthropometry>>.OnNavigatedToAsync(List<Anthropometry> parameter, CancellationToken _)
    {
        var ordered = (parameter ?? []).OrderByDescending(e => e.DateRecorded).ToList();

        AnthropometryList = [.. ordered];
        HasData = AnthropometryList is { Count: > 0 };

        return Task.CompletedTask;
    }

    [RelayCommand]
    private async Task ClearAllRecordsAsync()
    {
        var ok = await ExecuteSafeAsync(
            async () =>
            {
                await Sender.Send(new ClearAnthropometriesCommand());
            },
            loadingMessage: "Clearing Records...");

        if (ok)
        {
            AnthropometryList.Clear();
            HasData = false;
            await Notifier.ShowAsync("All BMI records cleared.", NotifierKind.Success);
            await Navigation.PopAsync();
        }
    }
}
