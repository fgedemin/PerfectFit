using PerfectFit.Client.Core.ViewModels.Workouts;

namespace PerfectFit.Client.MAUI.Views;

public partial class WorkoutPlanDetailsPage : ContentPage
{
    public WorkoutPlanDetailsPage(WorkoutPlanDetailsViewModel viewModel)
    {
        InitializeComponent();
        BindingContext = viewModel;
    }
}