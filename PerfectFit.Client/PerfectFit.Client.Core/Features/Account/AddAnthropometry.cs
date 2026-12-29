using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Caching;
using PerfectFit.Client.Core.Http.Accounts;
using PerfectFit.Client.Core.Models.Requests;

namespace PerfectFit.Client.Core.Features.Account;

public sealed record AddAnthropometryCommand(float Height, float Weight) : ICommand;

public sealed class AddAnthropometryCommandHandler(IAccountHttpClient accountClient, ISessionCache cache) : ICommandHandler<AddAnthropometryCommand>
{
    public async ValueTask<Unit> Handle(AddAnthropometryCommand command, CancellationToken cancellationToken)
    {
        await accountClient.AddAnthropometryAsync(new AddAnthropometry { Height = command.Height, Weight = command.Weight }, cancellationToken);

        cache.Remove(CacheKeys.Account);

        return Unit.Value;
    }
}
