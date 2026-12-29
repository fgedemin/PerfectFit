using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Caching;
using PerfectFit.Client.Core.Http.Accounts;

namespace PerfectFit.Client.Core.Features.Account;

public sealed record GetAccountQuery(bool ForceRefresh = false) : IQuery<Models.Responses.Accounts.Account>;

public sealed class GetAccountQueryHandler(IAccountHttpClient accountClient, ISessionCache cache) : IQueryHandler<GetAccountQuery, Models.Responses.Accounts.Account>
{
    public async ValueTask<Models.Responses.Accounts.Account> Handle(GetAccountQuery query, CancellationToken cancellationToken)
    {
        if (query.ForceRefresh is false && cache.TryGet<Models.Responses.Accounts.Account>(CacheKeys.Account, out var cached) && cached is not null)
        {
            return cached;
        }

        var account = await accountClient.GetAccountAsync(cancellationToken);
        
        cache.Set(CacheKeys.Account, account);

        return account;
    }
}
