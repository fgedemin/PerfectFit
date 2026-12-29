using PerfectFit.Client.Core.ViewModels.Account;

namespace PerfectFit.Client.MAUI.Views;

public partial class ChangePasswordPage : ContentPage
{
    public ChangePasswordPage(ChangePasswordViewModel viewModel)
    {
        InitializeComponent();
        BindingContext = viewModel;
    }
}