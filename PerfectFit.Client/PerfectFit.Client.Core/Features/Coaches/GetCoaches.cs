using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Caching;
using PerfectFit.Client.Core.Http.Coaches;
using PerfectFit.Client.Core.Models.Responses.Coaches;

namespace PerfectFit.Client.Core.Features.Coaches;

public sealed record GetCoachesQuery(bool ForceRefresh = false) : IQuery<List<Coach>>;

public sealed class GetCoachesQueryHandler(ICoachHttpClient coachClient, ISessionCache cache) : IQueryHandler<GetCoachesQuery, List<Coach>>
{
    public async ValueTask<List<Coach>> Handle(GetCoachesQuery query, CancellationToken cancellationToken)
    {
        if (query.ForceRefresh is false && cache.TryGet<List<Coach>>(CacheKeys.Coaches, out var cached) && cached is not null)
        {
            return cached;
        }

        var coaches = await coachClient.GetAllCoachesAsync(cancellationToken);

        cache.Set(CacheKeys.Coaches, coaches);

        return coaches;
    }
}
