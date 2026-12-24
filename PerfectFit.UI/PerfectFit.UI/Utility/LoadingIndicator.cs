using Microsoft.Extensions.DependencyInjection;
using PerfectFit.UI.Helpers;
using PerfectFit.UI.Views;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Xamarin.Forms;

namespace PerfectFit.UI.Utility
{
    public static class LoadingIndicator
    {
        public static async Task Show(string message = null)
        {
            var page = ActivatorUtilities.CreateInstance<LoadingPage>(ServiceContainer.Instance, message);

            await Application.Current.MainPage.Navigation.PushModalAsync(page, false);
        }

        public static async Task Hide()
        {
            await Application.Current.MainPage.Navigation.PopModalAsync(false);
        }
    }
}
