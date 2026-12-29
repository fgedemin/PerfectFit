namespace PerfectFit.Client.Core.Abstractions;

public interface ILoadingService
{
    Task<IAsyncDisposable> BeginScopeAsync(string? message = null);
}
