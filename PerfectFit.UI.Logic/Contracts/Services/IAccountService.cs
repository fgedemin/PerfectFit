using PerfectFit.UI.Logic.Models;
using System.Threading;
using System.Threading.Tasks;

namespace PerfectFit.UI.Logic.Contracts.Services
{
    public interface IAccountService
    {
        Task GetAccountAsync(CancellationToken cancellationToken = default);
        Task UpdatePasswordAsync(UpdatePassword request, CancellationToken cancellationToken = default);
        Task UpdatePersonalInformationAsync(UpdatePersonalInformation request, CancellationToken cancellationToken = default);
    }
}
