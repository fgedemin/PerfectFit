using PerfectFit.UI.Models.Requests;
using System;
using System.Collections.Generic;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace PerfectFit.UI.Contracts.Services
{
    public interface IAuthService
    {
        Task RegisterAsync(RegisterAccount request, CancellationToken cancellationToken = default);
        Task LoginAsync(LoginAccount request, CancellationToken cancellationToken = default);
        Task LogoutAsync(CancellationToken cancellationToken = default);

        Task VerifyAsync();
    }
}
