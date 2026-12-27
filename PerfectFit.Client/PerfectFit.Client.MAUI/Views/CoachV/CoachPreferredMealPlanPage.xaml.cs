using PerfectFit.UI.Helpers;
using PerfectFit.UI.ViewModels.CoachVM;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

using Xamarin.Forms;
using Xamarin.Forms.Xaml;

namespace PerfectFit.UI.Views.CoachV
{
    [XamlCompilation(XamlCompilationOptions.Compile)]
    public partial class CoachPreferredMealPlanPage : ContentPage
    {
        public CoachPreferredMealPlanPage()
        {
            InitializeComponent();

            BindingContext = ServiceContainer.Instance.GetService<CoachPreferredMealPlanViewModel>();
        }
    }
}