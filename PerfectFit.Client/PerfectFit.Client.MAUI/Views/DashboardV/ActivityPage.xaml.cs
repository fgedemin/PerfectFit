using PerfectFit.UI.Helpers;
using PerfectFit.UI.ViewModels.DashboardVM;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

using Xamarin.Forms;
using Xamarin.Forms.Xaml;

namespace PerfectFit.UI.Views.DashboardV
{
    [XamlCompilation(XamlCompilationOptions.Compile)]
    public partial class ActivityPage : ContentPage
    {
        public ActivityPage()
        {
            InitializeComponent();

            BindingContext = ServiceContainer.Instance.GetService<ActivityViewModel>();
        }
    }
}