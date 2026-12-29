using PerfectFit.Client.Core.ViewModels.Coaches;

namespace PerfectFit.Client.MAUI.Views;

public partial class CoachPreferredMealPlanPage : ContentPage
{
    public CoachPreferredMealPlanPage(CoachPreferredMealPlanViewModel viewModel)
    {
        InitializeComponent();
        BindingContext = viewModel;
    }
}