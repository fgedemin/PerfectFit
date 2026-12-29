using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Caching;
using PerfectFit.Client.Core.Http.MealPlans;

namespace PerfectFit.Client.Core.Features.MealPlans;

public sealed record RemoveMealPlanCommand : ICommand;

public sealed class RemoveMealPlanCommandHandler(IMealPlanHttpClient mealPlanClient, ISessionCache cache) : ICommandHandler<RemoveMealPlanCommand>
{
    public async ValueTask<Unit> Handle(RemoveMealPlanCommand command, CancellationToken cancellationToken)
    {
        await mealPlanClient.RemoveMealPlanAsync(cancellationToken);
        
        cache.Remove(CacheKeys.SelectedMealPlan);
        cache.RemoveByPrefix(CacheKeys.MealsTodayPrefix);
        
        return Unit.Value;
    }
}
