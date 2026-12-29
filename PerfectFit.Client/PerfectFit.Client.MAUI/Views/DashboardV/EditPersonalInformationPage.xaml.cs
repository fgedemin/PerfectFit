using PerfectFit.Client.Core.ViewModels.Dashboard;

namespace PerfectFit.Client.MAUI.Views;

public partial class EditPersonalInformationPage : ContentPage
{
    public EditPersonalInformationPage(EditPersonalInformationViewModel viewModel)
    {
        InitializeComponent();
        BindingContext = viewModel;
    }
}