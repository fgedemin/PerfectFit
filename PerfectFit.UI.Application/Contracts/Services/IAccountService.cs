using PerfectFit.UI.Application.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace PerfectFit.UI.Application.Contracts.Services
{
    public interface IAccountService
    {
        Task GetAccountAsync(CancellationToken cancellationToken = default);
        Task UpdatePasswordAsync(UpdatePasswordModel model, CancellationToken cancellationToken = default);
        Task UpdatePersonalInformationAsync(UpdatePersonalInformationModel model, CancellationToken cancellationToken = default);
    }
}
