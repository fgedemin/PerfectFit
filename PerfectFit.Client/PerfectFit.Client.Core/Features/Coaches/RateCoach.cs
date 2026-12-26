using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Caching;
using PerfectFit.Client.Core.Http.Coaches;
using PerfectFit.Client.Core.Models.Requests;

namespace PerfectFit.Client.Core.Features.Coaches;

public sealed record RateCoachCommand(int Rating) : ICommand;

public sealed class RateCoachCommandHandler(ICoachHttpClient coachClient, ISessionCache cache) : ICommandHandler<RateCoachCommand>
{
    public async ValueTask<Unit> Handle(RateCoachCommand command, CancellationToken cancellationToken)
    {
        var request = new AddRating { Value = command.Rating };
        await coachClient.RateCoachAsync(request, cancellationToken);

        cache.Remove(CacheKeys.Coaches);
        cache.Remove(CacheKeys.SelectedCoach);

        return Unit.Value;
    }
}
