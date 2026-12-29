using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Http;
using PerfectFit.Client.Core.Http.Auth;

namespace PerfectFit.Client.Core.Features.Auth;

public sealed record VerifySessionQuery : IQuery<bool>;

public sealed class VerifySessionQueryHandler(IAuthHttpClient authClient, ITokenStore tokenStore, ISessionCache cache) : IQueryHandler<VerifySessionQuery, bool>
{
    public async ValueTask<bool> Handle(VerifySessionQuery query, CancellationToken cancellationToken)
    {
        var token = await tokenStore.GetAccessTokenAsync(cancellationToken);

        if (string.IsNullOrWhiteSpace(token))
        {
            return false;
        }

        try
        {
            await authClient.VerifyAsync(cancellationToken);

            return true;
        }
        catch (ApiException ex) when (ex.IsUnauthorized)
        {
            cache.Clear();

            await tokenStore.ClearAsync(cancellationToken);

            return false;
        }
    }
}
