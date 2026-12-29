using PerfectFit.Client.Core.ViewModels.MealPlans;

namespace PerfectFit.Client.MAUI.Views;

public partial class SelectedMealPlanDetailsPage : ContentPage
{
    public SelectedMealPlanDetailsPage(SelectedMealPlanDetailsViewModel viewModel)
    {
        InitializeComponent();
        BindingContext = viewModel;
    }
}