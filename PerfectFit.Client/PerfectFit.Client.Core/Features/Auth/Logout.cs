using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Http;
using PerfectFit.Client.Core.Http.Auth;

namespace PerfectFit.Client.Core.Features.Auth;

public sealed record LogoutCommand : ICommand;

public sealed class LogoutCommandHandler(IAuthHttpClient authClient, ITokenStore tokenStore, ISessionCache cache) : ICommandHandler<LogoutCommand>
{
    public async ValueTask<Unit> Handle(LogoutCommand command, CancellationToken cancellationToken)
    {
        try
        {
            await authClient.LogoutAsync(cancellationToken);
        }
        catch (ApiException ex) when (ex.IsUnauthorized)
        {
            
        }
        finally
        {
            cache.Clear();
            await tokenStore.ClearAsync(cancellationToken);
        }

        return Unit.Value;
    }
}
