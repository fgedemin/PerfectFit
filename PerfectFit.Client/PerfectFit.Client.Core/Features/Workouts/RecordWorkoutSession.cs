using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Caching;
using PerfectFit.Client.Core.Http.Workouts;
using PerfectFit.Client.Core.Models.Requests;

namespace PerfectFit.Client.Core.Features.Workouts;

public sealed record RecordWorkoutSessionCommand(List<WorkoutSessionDetail> Details) : ICommand;

public sealed class RecordWorkoutSessionCommandHandler(IWorkoutHttpClient workoutClient, ISessionCache cache) : ICommandHandler<RecordWorkoutSessionCommand>
{
    public async ValueTask<Unit> Handle(RecordWorkoutSessionCommand command, CancellationToken cancellationToken)
    {
        var request = new WorkoutSession { Details = command.Details };
        
        await workoutClient.AddWorkoutSessionAsync(request, cancellationToken);

        cache.RemoveByPrefix(CacheKeys.ActivitiesPrefix);

        return Unit.Value;
    }
}
