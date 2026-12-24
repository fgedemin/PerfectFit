using System;
using System.Collections.Generic;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.UI.Contracts.Services
{
    public interface IDialogService
    {
        Task DisplayMessageAsync(string title, string message);
        Task<bool> DisplayMessageAsync(string title, string message, string accept, string cancel);
    }
}
