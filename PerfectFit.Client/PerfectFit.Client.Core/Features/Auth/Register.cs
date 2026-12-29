using Mediator;
using PerfectFit.Client.Core.Http.Auth;
using PerfectFit.Client.Core.Models.Requests;

namespace PerfectFit.Client.Core.Features.Auth;

public sealed record RegisterCommand(RegisterAccount Request) : ICommand;

public sealed class RegisterCommandHandler(IAuthHttpClient authClient) : ICommandHandler<RegisterCommand>
{
    public async ValueTask<Unit> Handle(RegisterCommand command, CancellationToken cancellationToken)
    {
        await authClient.RegisterAsync(command.Request, cancellationToken);

        return Unit.Value;
    }
}
