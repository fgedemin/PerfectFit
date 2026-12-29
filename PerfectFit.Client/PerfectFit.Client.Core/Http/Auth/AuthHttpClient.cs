using PerfectFit.Client.Core.Models.Requests;

namespace PerfectFit.Client.Core.Http.Auth;

public sealed class AuthHttpClient(HttpClient httpClient) : ApiHttpClientBase(httpClient), IAuthHttpClient
{
    public async Task<AccountToken> LoginAsync(LoginAccount request, CancellationToken ct = default)
    {
        var token = await SendForJsonAsync<AccountToken>(HttpMethod.Post, "account/login", request, ct);

        if (token is null || string.IsNullOrWhiteSpace(token.Access))
        {
            throw new ApiException(System.Net.HttpStatusCode.InternalServerError, "The server did not return an access token.");
        }

        return token;
    }

    public Task RegisterAsync(RegisterAccount request, CancellationToken ct = default)
    {
        return SendForRawAsync(HttpMethod.Post, "account/register", request, ct);
    }

    public Task LogoutAsync(CancellationToken ct = default)
    {
        return SendForRawAsync(HttpMethod.Delete, "account/logout", null, ct);
    }

    public Task VerifyAsync(CancellationToken ct = default)
    {
        return SendForRawAsync(HttpMethod.Get, "account/verify", null, ct);
    }
}
