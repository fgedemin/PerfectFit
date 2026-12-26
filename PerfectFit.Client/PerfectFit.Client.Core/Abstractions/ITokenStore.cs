namespace PerfectFit.Client.Core.Abstractions;

public interface ITokenStore
{
    Task<string?> GetAccessTokenAsync(CancellationToken ct = default);
    Task SetAccessTokenAsync(string token, CancellationToken ct = default);
    Task ClearAsync(CancellationToken ct = default);
}
