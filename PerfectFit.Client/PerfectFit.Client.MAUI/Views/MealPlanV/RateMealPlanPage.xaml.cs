using PerfectFit.UI.Helpers;
using PerfectFit.UI.ViewModels.MealPlanVM;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

using Xamarin.Forms;
using Xamarin.Forms.Xaml;

namespace PerfectFit.UI.Views.MealPlanV
{
    [XamlCompilation(XamlCompilationOptions.Compile)]
    public partial class RateMealPlanPage : ContentPage
    {
        public RateMealPlanPage()
        {
            InitializeComponent();

            BindingContext = ServiceContainer.Instance.GetService<RateMealPlanViewModel>();
        }

        private void Slider_ValueChanged(object sender, ValueChangedEventArgs e)
        {
            ratingSlider.Value = Math.Floor(e.NewValue);
        }
    }
}