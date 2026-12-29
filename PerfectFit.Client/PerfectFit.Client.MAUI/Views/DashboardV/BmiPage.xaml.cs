using PerfectFit.Client.Core.ViewModels.Dashboard;

namespace PerfectFit.Client.MAUI.Views;

public partial class BmiPage : ContentPage
{
    public BmiPage(AnthropometriesViewModel viewModel)
    {
        InitializeComponent();
        BindingContext = viewModel;
    }
}