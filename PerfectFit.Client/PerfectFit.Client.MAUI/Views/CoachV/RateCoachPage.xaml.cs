using PerfectFit.Client.Core.ViewModels.Coaches;

namespace PerfectFit.Client.MAUI.Views;

public partial class RateCoachPage : ContentPage
{
    public RateCoachPage(RateCoachViewModel viewModel)
    {
        InitializeComponent();
        BindingContext = viewModel;
    }
}