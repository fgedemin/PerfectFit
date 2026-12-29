using PerfectFit.Client.Core.ViewModels.MealPlans;

namespace PerfectFit.Client.MAUI.Views;

public partial class MealDetailsPage : ContentPage
{
    public MealDetailsPage(MealDetailsViewModel viewModel)
    {
        InitializeComponent();
        BindingContext = viewModel;
    }
}