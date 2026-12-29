using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Caching;
using PerfectFit.Client.Core.Http.MealPlans;
using PerfectFit.Client.Core.Models.Responses.MealPlans;

namespace PerfectFit.Client.Core.Features.MealPlans;

public sealed record GetMealsTodayQuery(bool ForceRefresh = false) : IQuery<MealsToday?>;

public sealed class GetMealsTodayQueryHandler(IMealPlanHttpClient mealPlanClient, ISessionCache cache) : IQueryHandler<GetMealsTodayQuery, MealsToday?>
{
    public async ValueTask<MealsToday?> Handle(GetMealsTodayQuery query, CancellationToken cancellationToken)
    {
        var key = CacheKeys.MealsToday(DateOnly.FromDateTime(DateTime.Now));

        if (query.ForceRefresh is false && cache.TryGet<MealsToday?>(key, out var cached))
        {
            return cached;
        }

        var mealsToday = await mealPlanClient.GetMealsTodayAsync(cancellationToken);
        
        cache.Set(key, mealsToday);

        return mealsToday;
    }
}
