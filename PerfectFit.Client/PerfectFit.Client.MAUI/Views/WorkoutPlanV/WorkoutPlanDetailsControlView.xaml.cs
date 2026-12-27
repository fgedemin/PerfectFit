using PerfectFit.UI.Helpers;
using PerfectFit.UI.ViewModels.WorkoutPlanVM;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

using Xamarin.Forms;
using Xamarin.Forms.Xaml;

namespace PerfectFit.UI.Views.WorkoutPlanV
{
    [XamlCompilation(XamlCompilationOptions.Compile)]
    public partial class WorkoutPlanDetailsControlView : ContentView
    {
        public WorkoutPlanDetailsControlView()
        {
            InitializeComponent();

            BindingContext = ServiceContainer.Instance.GetService<WorkoutPlanDetailsControlViewModel>();
        }
    }
}