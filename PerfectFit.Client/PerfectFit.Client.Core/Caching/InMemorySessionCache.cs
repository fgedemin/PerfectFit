using PerfectFit.Client.Core.Abstractions;
using System.Collections.Concurrent;

namespace PerfectFit.Client.Core.Caching;

public sealed class InMemorySessionCache(TimeProvider? timeProvider = null) : ISessionCache
{
    private sealed record CacheEntry(object? Value, DateTimeOffset ExpiresAt);

    private static readonly TimeSpan DefaultTtl = TimeSpan.FromMinutes(5);

    private readonly ConcurrentDictionary<string, CacheEntry> entries = new(StringComparer.Ordinal);
    private readonly TimeProvider timeProvider = timeProvider ?? TimeProvider.System;

    public bool TryGet<T>(string key, out T? value)
    {
        if (entries.TryGetValue(key, out var entry))
        {
            if (timeProvider.GetUtcNow() < entry.ExpiresAt)
            {
                if (entry.Value is null)
                {
                    value = default;
                    return true;
                }

                if (entry.Value is T typed)
                {
                    value = typed;
                    return true;
                }
            }

            entries.TryRemove(key, out _);
        }

        value = default;

        return false;
    }

    public void Set<T>(string key, T value, TimeSpan? ttl = null)
    {
        var expiresAt = timeProvider.GetUtcNow().Add(ttl ?? DefaultTtl);
        entries[key] = new CacheEntry(value, expiresAt);
    }

    public void Remove(string key)
    {
        entries.TryRemove(key, out _);
    }

    public void RemoveByPrefix(string prefix)
    {
        foreach (var key in entries.Keys)
        {
            if (key.StartsWith(prefix, StringComparison.Ordinal))
            {
                entries.TryRemove(key, out _);
            }
        }
    }

    public void Clear()
    {
        entries.Clear();
    }
}
