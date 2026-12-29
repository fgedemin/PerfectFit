using PerfectFit.Client.Core.ViewModels.Dashboard;

namespace PerfectFit.Client.MAUI.Views.DashboardV;

public partial class ActivityPage : ContentPage
{
    public ActivityPage(ActivityViewModel viewModel)
    {
        InitializeComponent();
        BindingContext = viewModel;
    }
}