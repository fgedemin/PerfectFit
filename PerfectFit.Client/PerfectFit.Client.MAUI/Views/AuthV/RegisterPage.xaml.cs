using PerfectFit.Client.Core.ViewModels.Auth;

namespace PerfectFit.Client.MAUI.Views;

public partial class RegisterPage : ContentPage
{
    public RegisterPage(RegisterViewModel viewModel)
    {
        InitializeComponent();
        BindingContext = viewModel;
    }
}