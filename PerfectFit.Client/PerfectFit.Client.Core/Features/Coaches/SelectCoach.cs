using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Caching;
using PerfectFit.Client.Core.Http.Coaches;

namespace PerfectFit.Client.Core.Features.Coaches;

public sealed record SelectCoachCommand(Guid CoachId) : ICommand;

public sealed class SelectCoachCommandHandler(ICoachHttpClient coachClient, ISessionCache cache) : ICommandHandler<SelectCoachCommand>
{
    public async ValueTask<Unit> Handle(SelectCoachCommand command, CancellationToken cancellationToken)
    {
        await coachClient.SetCoachAsync(command.CoachId, cancellationToken);

        cache.Remove(CacheKeys.SelectedCoach);
        cache.Remove(CacheKeys.WorkoutPlans);

        return Unit.Value;
    }
}
