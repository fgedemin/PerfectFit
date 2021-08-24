using System;
using System.Collections.Generic;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.UI.Contracts.Services
{
    public interface IDialogService
    {
        Task DisplayMessage(string title, string message);
        Task DisplayError(string title, string message, string accept, string cancel);
    }
}
