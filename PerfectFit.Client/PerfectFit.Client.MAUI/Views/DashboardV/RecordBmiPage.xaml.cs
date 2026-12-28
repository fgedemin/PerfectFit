using PerfectFit.Client.Core.ViewModels.Dashboard;

namespace PerfectFit.Client.MAUI.Views;

public partial class RecordBmiPage : ContentPage
{
    public RecordBmiPage(RecordBmiViewModel viewModel)
    {
        InitializeComponent();
        BindingContext = viewModel;
    }
}