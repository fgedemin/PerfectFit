using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Features.Coaches;
using PerfectFit.Client.Core.Models.Responses.Coaches;

namespace PerfectFit.Client.Core.ViewModels.Coaches;

public sealed partial class CoachDetailsViewModel(ISender sender, INavigationService navigation, INotifier notifier, ILoadingService loading, CoachDetailsControlViewModel details) : ViewModelBase(sender, navigation, notifier, loading), INavigationAware<CoachDetailsParameter>
{
    [ObservableProperty]
    public partial Coach Coach { get; set; } = new();

    [ObservableProperty]
    [NotifyCanExecuteChangedFor(nameof(SelectCoachCommand))]
    public partial bool IsNotSelected { get; set; } = true;

    public CoachDetailsControlViewModel Details { get; } = details;

    Task INavigationAware<CoachDetailsParameter>.OnNavigatedToAsync(CoachDetailsParameter parameter, CancellationToken ct)
    {
        Coach = parameter.Coach;
        Details.SetCoach(parameter.Coach);
        IsNotSelected = parameter.SelectedCoachId != parameter.Coach.CoachID;
        return Task.CompletedTask;
    }

    private bool CanSelectCoach()
    {
        return IsNotSelected;
    }

    [RelayCommand(CanExecute = nameof(CanSelectCoach))]
    private async Task SelectCoachAsync()
    {
        var ok = await ExecuteSafeAsync(
            async () =>
            {
                await Sender.Send(new SelectCoachCommand(Coach.CoachID));
            },
            loadingMessage: "Selecting Coach...");

        if (ok)
        {
            await Notifier.ShowAsync("Coach selected.", NotifierKind.Success);
            await Navigation.PopAsync();
        }
    }
}
