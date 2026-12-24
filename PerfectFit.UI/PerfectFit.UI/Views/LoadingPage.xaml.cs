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
    public partial class LoadingPage : ContentPage
    {
        public LoadingPage(string message = null)
        {
            InitializeComponent();

            BindingContext = null;

            LoadingText.Text = !string.IsNullOrWhiteSpace(message) ? message : LoadingText.Text;
        }

        protected override bool OnBackButtonPressed()
        {
            return true;
        }
    }
}