using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Caching;
using PerfectFit.Client.Core.Http.MealPlans;

namespace PerfectFit.Client.Core.Features.MealPlans;

public sealed record SelectMealPlanCommand(Guid MealPlanId) : ICommand;

public sealed class SelectMealPlanCommandHandler(IMealPlanHttpClient mealPlanClient, ISessionCache cache) : ICommandHandler<SelectMealPlanCommand>
{
    public async ValueTask<Unit> Handle(SelectMealPlanCommand command, CancellationToken cancellationToken)
    {
        await mealPlanClient.SetMealPlanAsync(command.MealPlanId, cancellationToken);
        
        cache.Remove(CacheKeys.SelectedMealPlan);
        cache.RemoveByPrefix(CacheKeys.MealsTodayPrefix);
        
        return Unit.Value;
    }
}
