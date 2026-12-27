using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.ViewModels.Auth;

namespace PerfectFit.Client.MAUI.Views;

public partial class LoginPage : ContentPage
{
    public LoginPage(LoginViewModel viewModel)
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