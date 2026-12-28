using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.ViewModels.Dashboard;

namespace PerfectFit.Client.MAUI.Views;

public partial class DashboardPage : ContentPage
{
    public DashboardPage(DashboardViewModel viewModel)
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