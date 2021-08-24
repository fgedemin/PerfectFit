using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.Hosting;
using PerfectFit.UI.Helpers;
using PerfectFit.UI.Logic;
using PerfectFit.UI.Logic.Services;
using PerfectFit.UI.Views;
using System;
using Xamarin.Forms;
using Xamarin.Forms.Xaml;

namespace PerfectFit.UI
{
    public partial class App : Application
    {
        public App()
        {
            InitializeComponent();

            Current.MainPage = ActivatorUtilities.CreateInstance<AppShell>(ServiceContainer.Instance);
        }

        protected override void OnStart() { }
        protected override void OnSleep() { }
        protected override void OnResume() { }
    }
}
