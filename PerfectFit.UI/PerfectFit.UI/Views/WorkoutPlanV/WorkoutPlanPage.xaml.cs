using PerfectFit.UI.Helpers;
using PerfectFit.UI.ViewModels;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

using Xamarin.Forms;
using Xamarin.Forms.Xaml;

namespace PerfectFit.UI.Views
{
    [XamlCompilation(XamlCompilationOptions.Compile)]
    public partial class WorkoutPlanPage : ContentPage
    {
        public WorkoutPlanPage()
        {
            InitializeComponent();
            BindingContext = ServiceContainer.Instance.GetService<WorkoutPlanViewModel>();
        }
    }
}