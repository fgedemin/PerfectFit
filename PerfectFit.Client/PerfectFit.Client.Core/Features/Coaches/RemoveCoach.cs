using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Caching;
using PerfectFit.Client.Core.Http.Coaches;

namespace PerfectFit.Client.Core.Features.Coaches;

public sealed record RemoveCoachCommand : ICommand;

public sealed class RemoveCoachCommandHandler(ICoachHttpClient coachClient, ISessionCache cache) : ICommandHandler<RemoveCoachCommand>
{
    public async ValueTask<Unit> Handle(RemoveCoachCommand command, CancellationToken cancellationToken)
    {
        await coachClient.RemoveCoachAsync(cancellationToken);

        cache.Remove(CacheKeys.SelectedCoach);
        cache.Remove(CacheKeys.WorkoutPlans);

        return Unit.Value;
    }
}
