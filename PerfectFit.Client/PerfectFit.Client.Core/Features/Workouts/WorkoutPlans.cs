using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Caching;
using PerfectFit.Client.Core.Http.Workouts;

namespace PerfectFit.Client.Core.Features.Workouts;

public sealed record GetWorkoutPlansQuery(bool ForceRefresh = false) : IQuery<WorkoutPlansResult>;

public sealed class GetWorkoutPlansQueryHandler(IWorkoutHttpClient workoutClient, ISessionCache cache) : IQueryHandler<GetWorkoutPlansQuery, WorkoutPlansResult>
{
    public async ValueTask<WorkoutPlansResult> Handle(GetWorkoutPlansQuery query, CancellationToken cancellationToken)
    {
        if (query.ForceRefresh is false && cache.TryGet<WorkoutPlansResult>(CacheKeys.WorkoutPlans, out var cached) && cached is not null)
        {
            return cached;
        }

        var preferred = await workoutClient.GetWorkoutPlansAsync(cancellationToken);

        var result = preferred is null ? new WorkoutPlansResult(false, []) : new WorkoutPlansResult(true, preferred.WorkoutPlans);

        cache.Set(CacheKeys.WorkoutPlans, result);

        return result;
    }
}
