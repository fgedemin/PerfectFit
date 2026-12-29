using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Caching;
using PerfectFit.Client.Core.Http.Accounts;

namespace PerfectFit.Client.Core.Features.Account;

public sealed record ClearAnthropometriesCommand : ICommand;

public sealed class ClearAnthropometriesCommandHandler(IAccountHttpClient accountClient, ISessionCache cache) : ICommandHandler<ClearAnthropometriesCommand>
{
    public async ValueTask<Unit> Handle(ClearAnthropometriesCommand command, CancellationToken cancellationToken)
    {
        await accountClient.ClearAllAnthropometriesAsync(cancellationToken);

        cache.Remove(CacheKeys.Account);

        return Unit.Value;
    }
}
