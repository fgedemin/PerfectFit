using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Caching;
using PerfectFit.Client.Core.Http.Accounts;
using PerfectFit.Client.Core.Models.Responses.Activities;

namespace PerfectFit.Client.Core.Features.Account;

public sealed record GetActivitiesQuery(DateOnly Date, bool ForceRefresh = false) : IQuery<List<Activity>>;

public sealed class GetActivitiesQueryHandler(IAccountHttpClient accountClient, ISessionCache cache) : IQueryHandler<GetActivitiesQuery, List<Activity>>
{
    private static readonly TimeSpan ActivitiesTtl = TimeSpan.FromMinutes(2);

    public async ValueTask<List<Activity>> Handle(GetActivitiesQuery query, CancellationToken cancellationToken)
    {
        var key = CacheKeys.Activities(query.Date);

        if (query.ForceRefresh is false && cache.TryGet<List<Activity>>(key, out var cached) && cached is not null)
        {
            return cached;
        }

        var activities = await accountClient.GetActivitiesAsync(query.Date, cancellationToken);

        cache.Set(key, activities, ActivitiesTtl);

        return activities;
    }
}
