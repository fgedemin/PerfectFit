using Mediator;
using PerfectFit.Client.Core.Http.Accounts;
using PerfectFit.Client.Core.Models.Requests;

namespace PerfectFit.Client.Core.Features.Account;

public sealed record UpdatePasswordCommand(UpdatePassword Request) : ICommand;

public sealed class UpdatePasswordCommandHandler(IAccountHttpClient accountClient) : ICommandHandler<UpdatePasswordCommand>
{
    public async ValueTask<Unit> Handle(UpdatePasswordCommand command, CancellationToken cancellationToken)
    {
        await accountClient.UpdatePasswordAsync(command.Request, cancellationToken);

        return Unit.Value;
    }
}
