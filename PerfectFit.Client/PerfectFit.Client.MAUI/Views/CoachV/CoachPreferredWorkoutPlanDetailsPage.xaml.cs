using PerfectFit.Client.Core.ViewModels.Coaches;

namespace PerfectFit.Client.MAUI.Views;

public partial class CoachPreferredWorkoutPlanDetailsPage : ContentPage
{
    public CoachPreferredWorkoutPlanDetailsPage(CoachPreferredWorkoutPlanDetailsViewModel viewModel)
    {
        InitializeComponent();
        BindingContext = viewModel;
    }
}