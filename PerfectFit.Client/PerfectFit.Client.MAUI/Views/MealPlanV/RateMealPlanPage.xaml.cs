using PerfectFit.Client.Core.ViewModels.MealPlans;

namespace PerfectFit.Client.MAUI.Views;

public partial class RateMealPlanPage : ContentPage
{
    public RateMealPlanPage(RateMealPlanViewModel viewModel)
    {
        InitializeComponent();
        BindingContext = viewModel;
    }
}