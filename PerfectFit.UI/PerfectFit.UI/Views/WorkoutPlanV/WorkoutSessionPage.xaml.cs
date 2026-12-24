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
    public partial class WorkoutSessionPage : ContentPage
    {
        public WorkoutSessionPage()
        {
            InitializeComponent();

            BindingContext = ServiceContainer.Instance.GetService<WorkoutSessionViewModel>();
        }

        protected override bool OnBackButtonPressed()
        {
            Device.BeginInvokeOnMainThread(async () =>
            {
                if (await DisplayAlert("Warning", "Are you sure you want to quit this workout session?", "Yes", "No"))
                {
                    await Navigation.PopAsync();
                }
            });

            return true;
        }
    }
}