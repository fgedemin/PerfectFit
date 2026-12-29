using PerfectFit.Client.Core.Abstractions;
using System.Net.Http.Headers;

namespace PerfectFit.Client.Core.Http;

public sealed class JwtAuthHandler(ITokenStore tokenStore) : DelegatingHandler
{
    protected override async Task<HttpResponseMessage> SendAsync(HttpRequestMessage request, CancellationToken cancellationToken)
    {
        if (request.Headers.Authorization is null)
        {
            var token = await tokenStore.GetAccessTokenAsync(cancellationToken);

            if (string.IsNullOrWhiteSpace(token) is false)
            {
                request.Headers.Authorization = new AuthenticationHeaderValue("Bearer", token);
            }
        }

        return await base.SendAsync(request, cancellationToken);
    }
}
