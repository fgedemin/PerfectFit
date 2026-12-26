using PerfectFit.Client.Core.Models.Requests;

namespace PerfectFit.Client.Core.Http.Auth;

public interface IAuthHttpClient
{
    Task<AccountToken> LoginAsync(LoginAccount request, CancellationToken ct = default);
    Task RegisterAsync(RegisterAccount request, CancellationToken ct = default);
    Task LogoutAsync(CancellationToken ct = default);
    Task VerifyAsync(CancellationToken ct = default);
}
