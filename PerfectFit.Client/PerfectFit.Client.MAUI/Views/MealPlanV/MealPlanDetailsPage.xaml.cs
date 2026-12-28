using PerfectFit.Client.Core.ViewModels.MealPlans;

namespace PerfectFit.Client.MAUI.Views;

public partial class MealPlanDetailsPage : ContentPage
{
    public MealPlanDetailsPage(MealPlanDetailsViewModel viewModel)
    {
        InitializeComponent();
        BindingContext = viewModel;
    }
}