using PerfectFit.Application.Models.Requests.Authentication;
using PerfectFit.Application.Models.Responses;
using System;
using System.Threading;
using System.Threading.Tasks;

namespace PerfectFit.Application.Contracts
{
    public interface IAuthenticationService
    {
        Task<Response> RegisterAccountAsync(RegisterAccountRequest request, CancellationToken cancellationToken = default);
        Task<Response> LoginAccountAsync(LoginAccountRequest request, CancellationToken cancellationToken = default);
        Task<Response> RefreshTokenAsync(string rawRefreshToken, CancellationToken cancellationToken = default);
        Task<Response> LogoutAccountAsync(Guid accountID, CancellationToken cancellationToken = default);
    }
}
