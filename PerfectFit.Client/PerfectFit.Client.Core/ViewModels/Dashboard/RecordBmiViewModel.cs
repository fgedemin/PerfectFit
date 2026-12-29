using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Features.Account;

namespace PerfectFit.Client.Core.ViewModels.Dashboard;

public sealed partial class RecordBmiViewModel(ISender sender, INavigationService navigation, INotifier notifier, ILoadingService loading) : ViewModelBase(sender, navigation, notifier, loading), INavigationAware
{
    [ObservableProperty]
    public partial double Height { get; set; }

    [ObservableProperty]
    public partial double Weight { get; set; }

    Task INavigationAware.OnNavigatedToAsync(CancellationToken _)
    {
        InitializeCommand.Execute(null);
        return Task.CompletedTask;
    }

    [RelayCommand]
    private void Initialize()
    {
        Height = 170;
        Weight = 65;
    }

    [RelayCommand]
    private async Task RecordAsync()
    {
        if (Height is <= 0 || Weight is <= 0)
        {
            await Notifier.ShowAsync("Height and weight must be greater than zero.", NotifierKind.Error);
            return;
        }

        var ok = await ExecuteSafeAsync(
            async () =>
            {
                await Sender.Send(new AddAnthropometryCommand((float)Height, (float)Weight));
            },
            loadingMessage: "Saving BMI Record...");

        if (ok)
        {
            await Notifier.ShowAsync("BMI record saved.", NotifierKind.Success);
            await Navigation.PopAsync();
        }
    }
}
