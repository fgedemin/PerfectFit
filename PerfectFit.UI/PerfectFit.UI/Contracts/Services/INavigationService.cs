using System;
using System.Collections.Generic;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.UI.Contracts.Services
{
    public interface INavigationService
    {
        bool CanGoBack();

        Task NavigateToRootAsync(string state);
        Task GoBackAsync();
        Task NavigateAsync(string state);
    }
}
