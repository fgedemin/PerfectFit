using PerfectFit.Client.Core.ViewModels.MealPlans;

namespace PerfectFit.Client.MAUI.Views;

public partial class MealsTodayPage : ContentPage
{
    public MealsTodayPage(MealsTodayViewModel viewModel)
    {
        InitializeComponent();
        BindingContext = viewModel;
    }
}