using PerfectFit.Client.Core.ViewModels.Coaches;

namespace PerfectFit.Client.MAUI.Views;

public partial class SelectedCoachDetailsPage : ContentPage
{
    public SelectedCoachDetailsPage(SelectedCoachDetailsViewModel viewModel)
    {
        InitializeComponent();
        BindingContext = viewModel;
    }
}