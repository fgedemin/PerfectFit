using PerfectFit.UI.Application.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace PerfectFit.UI.Application.Contracts.Services
{
    public interface IAccountAuthenticationService
    {
        Task RegisterAsync(RegisterAccountModel model, CancellationToken cancellationToken = default);
        Task<AccountToken> LoginAsync(LoginAccountModel model, CancellationToken cancellationToken = default);
        Task<AccountToken> RefreshAsync(string refreshToken, CancellationToken cancellationToken = default);
        Task LogoutAsync(string accessToken, CancellationToken cancellationToken = default);
    }
}
