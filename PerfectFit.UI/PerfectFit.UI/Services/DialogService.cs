using PerfectFit.UI.Contracts.Services;
using System;
using System.Collections.Generic;
using System.Text;
using System.Threading.Tasks;
using Xamarin.Forms;

namespace PerfectFit.UI.Services
{
    public class DialogService : IDialogService
    {
        public DialogService()
        {

        }
        public async Task DisplayError(string title, string message, string accept, string cancel)
        {
            await Application.Current.MainPage.DisplayAlert(title, message, accept, cancel);
        }

        public async Task DisplayMessage(string title, string message)
        {
            await Application.Current.MainPage.DisplayAlert(title, message, "close");
        }
    }
}
