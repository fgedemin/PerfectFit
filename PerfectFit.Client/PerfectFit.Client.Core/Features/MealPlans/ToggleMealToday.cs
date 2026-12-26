using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Caching;
using PerfectFit.Client.Core.Http.MealPlans;
using PerfectFit.Client.Core.Models;
using PerfectFit.Client.Core.Models.Requests;

namespace PerfectFit.Client.Core.Features.MealPlans;

public sealed record ToggleMealTodayCommand(MealType MealType, bool IsTaken) : ICommand;

public sealed class ToggleMealTodayCommandHandler(IMealPlanHttpClient mealPlanClient, ISessionCache cache) : ICommandHandler<ToggleMealTodayCommand>
{
    public async ValueTask<Unit> Handle(ToggleMealTodayCommand command, CancellationToken cancellationToken)
    {
        var payload = new MealToday { MealType = command.MealType };

        if (command.IsTaken)
        {
            await mealPlanClient.TakeMealTodayAsync(payload, cancellationToken);
        }
        else
        {
            await mealPlanClient.RemoveMealTodayAsync(payload, cancellationToken);
        }

        cache.RemoveByPrefix(CacheKeys.MealsTodayPrefix);
        cache.RemoveByPrefix(CacheKeys.ActivitiesPrefix);

        return Unit.Value;
    }
}
