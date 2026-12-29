using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Models.Responses.Coaches;

namespace PerfectFit.Client.Core.ViewModels.Coaches;

public sealed partial class SelectedCoachMiniViewModel(INavigationService navigation) : ObservableObject
{
    [ObservableProperty]
    public partial Coach? SelectedCoach { get; set; }

    [ObservableProperty]
    public partial bool HasData { get; set; }

    public void SetSelectedCoach(Coach? coach)
    {
        SelectedCoach = coach;
        HasData = coach is not null;
    }

    [RelayCommand]
    private async Task ViewSelectedCoachAsync()
    {
        if (SelectedCoach is null)
        {
            return;
        }

        await navigation.PushAsync<SelectedCoachDetailsViewModel, Coach>(SelectedCoach);
    }
}