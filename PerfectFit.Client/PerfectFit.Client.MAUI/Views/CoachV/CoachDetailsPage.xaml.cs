using PerfectFit.Client.Core.ViewModels.Coaches;

namespace PerfectFit.Client.MAUI.Views;

public partial class CoachDetailsPage : ContentPage
{
    public CoachDetailsPage(CoachDetailsViewModel viewModel)
    {
        InitializeComponent();
        BindingContext = viewModel;
    }
}