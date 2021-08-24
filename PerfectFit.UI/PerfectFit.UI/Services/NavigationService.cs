using PerfectFit.UI.Contracts.Services;
using System;
using System.Collections.Generic;
using System.Text;
using System.Threading.Tasks;
using Xamarin.Forms;

namespace PerfectFit.UI.Services
{
    public class NavigationService : INavigationService 
    {

        public NavigationService()
        {

        }

        public bool CanGoBack()
        {
            return Application.Current.MainPage.Navigation.NavigationStack.Count > 0;
        }

        public async Task GoBackAsync()
        {
            if (CanGoBack())
                await Application.Current.MainPage.Navigation.PopAsync();
        }

        public async Task NavigateAsync(string state)
        {
            await Shell.Current.GoToAsync(state);
        }

        public async Task NavigateToRootAsync(string state)
        {
            await Shell.Current.GoToAsync(state);
        }
    }
}
