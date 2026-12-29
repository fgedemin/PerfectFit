using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Caching;
using PerfectFit.Client.Core.Http.MealPlans;
using PerfectFit.Client.Core.Models.Responses.MealPlans;

namespace PerfectFit.Client.Core.Features.MealPlans;

public sealed record GetSelectedMealPlanQuery(bool ForceRefresh = false) : IQuery<MealPlan?>;

public sealed class GetSelectedMealPlanQueryHandler(IMealPlanHttpClient mealPlanClient, ISessionCache cache) : IQueryHandler<GetSelectedMealPlanQuery, MealPlan?>
{
    public async ValueTask<MealPlan?> Handle(GetSelectedMealPlanQuery query, CancellationToken cancellationToken)
    {
        if (query.ForceRefresh is false && cache.TryGet<MealPlan?>(CacheKeys.SelectedMealPlan, out var cached))
        {
            return cached;
        }

        var selected = await mealPlanClient.GetSelectedMealPlanAsync(cancellationToken);
        
        cache.Set(CacheKeys.SelectedMealPlan, selected);
        
        return selected;
    }
}
