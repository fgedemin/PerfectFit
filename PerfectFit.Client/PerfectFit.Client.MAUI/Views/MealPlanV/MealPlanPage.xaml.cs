using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.ViewModels.MealPlans;

namespace PerfectFit.Client.MAUI.Views;

public partial class MealPlanPage : ContentPage
{
    public MealPlanPage(MealPlanViewModel viewModel)
    {
        InitializeComponent();
        BindingContext = viewModel;
    }

    protected override async void OnAppearing()
    {
        base.OnAppearing();

        if (BindingContext is INavigationAware aware)
        {
            await aware.OnNavigatedToAsync();
        }
    }
}