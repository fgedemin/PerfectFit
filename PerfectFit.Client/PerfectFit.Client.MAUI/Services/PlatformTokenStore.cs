using System.Text;
using Microsoft.Extensions.Options;
using PerfectFit.Client.Core.Abstractions;
#if WINDOWS
using System.Security.Cryptography;
#endif

namespace PerfectFit.Client.MAUI.Services;

public sealed class PlatformTokenStore(IOptions<TokenStorageOptions> options) : ITokenStore
{
    private TokenStorageOptions Config => options.Value;

#if WINDOWS
    private string GetWindowsTokenPath()
    {
        if (string.IsNullOrWhiteSpace(Config.WindowsFileName))
        {
            throw new InvalidOperationException("TokenStorage:WindowsFileName is not configured in appsettings.json.");
        }

        return Path.Combine(FileSystem.AppDataDirectory, Config.WindowsFileName);
    }
#else
    private string GetSecureStorageKey()
    {
        if (string.IsNullOrWhiteSpace(Config.SecureStorageKey))
        {
            throw new InvalidOperationException("TokenStorage:SecureStorageKey is not configured in appsettings.json.");
        }

        return Config.SecureStorageKey;
    }
#endif

    public async Task<string?> GetAccessTokenAsync(CancellationToken ct = default)
    {
#if WINDOWS
        try
        {
            var path = GetWindowsTokenPath();

            if (File.Exists(path) is false)
            {
                return null;
            }

            var encrypted = await File.ReadAllBytesAsync(path, ct);
            var plain = ProtectedData.Unprotect(encrypted, null, DataProtectionScope.CurrentUser);
            return Encoding.UTF8.GetString(plain);
        }
        catch
        {
            return null;
        }
#else
        try
        {
            return await SecureStorage.Default.GetAsync(GetSecureStorageKey());
        }
        catch
        {
            return null;
        }
#endif
    }

    public async Task SetAccessTokenAsync(string accessToken, CancellationToken ct = default)
    {
        if (string.IsNullOrWhiteSpace(accessToken))
        {
            await ClearAsync(ct);
            return;
        }

#if WINDOWS
        var path = GetWindowsTokenPath();
        var dir = Path.GetDirectoryName(path);
        if (string.IsNullOrEmpty(dir) is false)
        {
            Directory.CreateDirectory(dir);
        }

        var plain = Encoding.UTF8.GetBytes(accessToken);
        var encrypted = ProtectedData.Protect(plain, null, DataProtectionScope.CurrentUser);
        await File.WriteAllBytesAsync(path, encrypted, ct);
#else
        await SecureStorage.Default.SetAsync(GetSecureStorageKey(), accessToken);
#endif
    }

    public Task ClearAsync(CancellationToken ct = default)
    {
#if WINDOWS
        try
        {
            var path = GetWindowsTokenPath();
            if (File.Exists(path))
            {
                File.Delete(path);
            }
        }
        catch
        {
        }

        return Task.CompletedTask;
#else
        SecureStorage.Default.Remove(GetSecureStorageKey());
        return Task.CompletedTask;
#endif
    }
}
