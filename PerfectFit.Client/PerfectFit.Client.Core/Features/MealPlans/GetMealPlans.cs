using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Caching;
using PerfectFit.Client.Core.Http.MealPlans;
using PerfectFit.Client.Core.Models.Responses.MealPlans;

namespace PerfectFit.Client.Core.Features.MealPlans;

public sealed record GetMealPlansQuery(bool ForceRefresh = false) : IQuery<List<MealPlan>>;

public sealed class GetMealPlansQueryHandler(IMealPlanHttpClient mealPlanClient, ISessionCache cache) : IQueryHandler<GetMealPlansQuery, List<MealPlan>>
{
    public async ValueTask<List<MealPlan>> Handle(GetMealPlansQuery query, CancellationToken cancellationToken)
    {
        if (query.ForceRefresh is false && cache.TryGet<List<MealPlan>>(CacheKeys.MealPlans, out var cached) && cached is not null)
        {
            return cached;
        }

        var plans = await mealPlanClient.GetAllMealPlansAsync(cancellationToken);
        
        cache.Set(CacheKeys.MealPlans, plans);

        return plans;
    }
}
