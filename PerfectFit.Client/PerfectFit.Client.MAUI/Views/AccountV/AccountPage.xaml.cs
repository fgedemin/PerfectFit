using PerfectFit.Client.Core.ViewModels.Account;

namespace PerfectFit.Client.MAUI.Views;

public partial class AccountPage : ContentPage
{
    public AccountPage(AccountViewModel viewModel)
    {
        InitializeComponent();
        BindingContext = viewModel;
    }
}