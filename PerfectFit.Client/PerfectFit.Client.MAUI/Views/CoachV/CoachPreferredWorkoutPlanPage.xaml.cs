using PerfectFit.Client.Core.ViewModels.Coaches;

namespace PerfectFit.Client.MAUI.Views;

public partial class CoachPreferredWorkoutPlanPage : ContentPage
{
    public CoachPreferredWorkoutPlanPage(CoachPreferredWorkoutPlanViewModel viewModel)
    {
        InitializeComponent();
        BindingContext = viewModel;
    }
}