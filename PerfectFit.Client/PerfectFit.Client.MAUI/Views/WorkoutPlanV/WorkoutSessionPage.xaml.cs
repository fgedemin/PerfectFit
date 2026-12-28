using PerfectFit.Client.Core.ViewModels.Workouts;

namespace PerfectFit.Client.MAUI.Views;

public partial class WorkoutSessionPage : ContentPage
{
    public WorkoutSessionPage(WorkoutSessionViewModel viewModel)
    {
        InitializeComponent();
        BindingContext = viewModel;
    }

    protected override async void OnDisappearing()
    {
        base.OnDisappearing();

        if (BindingContext is WorkoutSessionViewModel vm)
        {
            await vm.QuitCommand.ExecuteAsync(null);
        }
    }

    protected override bool OnBackButtonPressed()
    {
        MainThread.BeginInvokeOnMainThread(async () =>
        {
            if (BindingContext is WorkoutSessionViewModel vm)
            {
                await vm.QuitCommand.ExecuteAsync(null);
            }

            await Navigation.PopAsync();
        });

        return true;
    }
}