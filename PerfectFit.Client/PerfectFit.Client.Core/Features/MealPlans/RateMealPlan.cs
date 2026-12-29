using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Caching;
using PerfectFit.Client.Core.Http.MealPlans;
using PerfectFit.Client.Core.Models.Requests;

namespace PerfectFit.Client.Core.Features.MealPlans;

public sealed record RateMealPlanCommand(int Rating) : ICommand;

public sealed class RateMealPlanCommandHandler(IMealPlanHttpClient mealPlanClient, ISessionCache cache) : ICommandHandler<RateMealPlanCommand>
{
    public async ValueTask<Unit> Handle(RateMealPlanCommand command, CancellationToken cancellationToken)
    {
        var request = new AddRating { Value = command.Rating };

        await mealPlanClient.RateMealPlanAsync(request, cancellationToken);
        
        cache.Remove(CacheKeys.MealPlans);
        cache.Remove(CacheKeys.SelectedMealPlan);
        
        return Unit.Value;
    }
}
