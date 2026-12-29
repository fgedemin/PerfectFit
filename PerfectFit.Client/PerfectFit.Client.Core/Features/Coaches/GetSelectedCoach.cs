using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Caching;
using PerfectFit.Client.Core.Http.Coaches;
using PerfectFit.Client.Core.Models.Responses.Coaches;

namespace PerfectFit.Client.Core.Features.Coaches;

public sealed record GetSelectedCoachQuery(bool ForceRefresh = false) : IQuery<Coach?>;

public sealed class GetSelectedCoachQueryHandler(ICoachHttpClient coachClient, ISessionCache cache) : IQueryHandler<GetSelectedCoachQuery, Coach?>
{
    public async ValueTask<Coach?> Handle(GetSelectedCoachQuery query, CancellationToken cancellationToken)
    {
        if (query.ForceRefresh is false && cache.TryGet<Coach?>(CacheKeys.SelectedCoach, out var cached))
        {
            return cached;
        }

        var selected = await coachClient.GetSelectedCoachAsync(cancellationToken);

        cache.Set(CacheKeys.SelectedCoach, selected);

        return selected;
    }
}
