using PerfectFit.Client.Core.ViewModels.Coaches;

namespace PerfectFit.Client.MAUI.Views;

public partial class CoachPreferredMealPlanDetailsPage : ContentPage
{
    public CoachPreferredMealPlanDetailsPage(CoachPreferredMealPlanDetailsViewModel viewModel)
    {
        InitializeComponent();
        BindingContext = viewModel;
    }
}