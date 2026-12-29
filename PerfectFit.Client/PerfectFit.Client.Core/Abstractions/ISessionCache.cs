namespace PerfectFit.Client.Core.Abstractions;

public interface ISessionCache
{
    bool TryGet<T>(string key, out T? value);
    void Set<T>(string key, T value, TimeSpan? ttl = null);
    void Remove(string key);
    void RemoveByPrefix(string prefix);
    void Clear();
}
