using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Caching;
using PerfectFit.Client.Core.Http.Accounts;
using PerfectFit.Client.Core.Models.Requests;

namespace PerfectFit.Client.Core.Features.Account;

public sealed record UpdatePersonalInfoCommand(UpdatePersonalInformation Request) : ICommand;

public sealed class UpdatePersonalInfoCommandHandler(IAccountHttpClient accountClient, ISessionCache cache) : ICommandHandler<UpdatePersonalInfoCommand>
{
    public async ValueTask<Unit> Handle(UpdatePersonalInfoCommand command, CancellationToken cancellationToken)
    {
        await accountClient.UpdatePersonalInformationAsync(command.Request, cancellationToken);

        cache.Remove(CacheKeys.Account);

        return Unit.Value;
    }
}
