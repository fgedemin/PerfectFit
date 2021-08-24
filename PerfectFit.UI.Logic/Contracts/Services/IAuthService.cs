using PerfectFit.UI.Logic.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace PerfectFit.UI.Logic.Contracts.Services
{
    public interface IAuthService
    {
        Task RegisterAsync(RegisterAccount request, CancellationToken cancellationToken = default);
        Task LoginAsync(LoginAccount request, CancellationToken cancellationToken = default);
        Task RefreshAsync(string refreshToken, CancellationToken cancellationToken = default);
        Task LogoutAsync(string accessToken, CancellationToken cancellationToken = default);
    }
}
