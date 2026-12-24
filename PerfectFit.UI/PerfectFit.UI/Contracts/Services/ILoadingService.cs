using System;
using System.Collections.Generic;
using System.Text;
using Xamarin.Forms;

namespace PerfectFit.UI.Contracts.Services
{
    public interface ILoadingService
    {
        void InitLoadingPage(ContentPage indicatorPage = null);
        void ShowLoadingPage(string message);
        void ShowLoadingPage();
        void HideLoadingPage();
    }
}
