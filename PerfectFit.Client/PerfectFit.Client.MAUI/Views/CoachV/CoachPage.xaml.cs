using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.ViewModels.Coaches;

namespace PerfectFit.Client.MAUI.Views;

public partial class CoachPage : ContentPage
{
    public CoachPage(CoachViewModel viewModel)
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