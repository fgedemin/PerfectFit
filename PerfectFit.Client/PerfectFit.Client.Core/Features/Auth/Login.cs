using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Http.Auth;
using PerfectFit.Client.Core.Models.Requests;

namespace PerfectFit.Client.Core.Features.Auth;

public sealed record LoginCommand(string EmailAddress, string Password) : ICommand;

public sealed class LoginCommandHandler(IAuthHttpClient authClient, ITokenStore tokenStore, ISessionCache cache) : ICommandHandler<LoginCommand>
{
    public async ValueTask<Unit> Handle(LoginCommand command, CancellationToken cancellationToken)
    {
        var request = new LoginAccount
        {
            EmailAddress = command.EmailAddress,
            Password = command.Password
        };

        var token = await authClient.LoginAsync(request, cancellationToken);

        cache.Clear();

        await tokenStore.SetAccessTokenAsync(token.Access, cancellationToken);
        
        return Unit.Value;
    }
}
