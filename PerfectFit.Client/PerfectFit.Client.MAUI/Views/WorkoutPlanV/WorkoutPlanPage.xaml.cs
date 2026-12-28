using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.ViewModels.Workouts;

namespace PerfectFit.Client.MAUI.Views;

public partial class WorkoutPlanPage : ContentPage
{
    public WorkoutPlanPage(WorkoutPlanViewModel viewModel)
    {
        InitializeComponent();
        BindingContext = viewModel;
    }

    protected override async void OnAppearing()
    {
        base.OnAppearing();

        if (BindingContext is INavigationAware aware)
        {
            await aware.OnNavigatedToAsync();
        }
    }
}