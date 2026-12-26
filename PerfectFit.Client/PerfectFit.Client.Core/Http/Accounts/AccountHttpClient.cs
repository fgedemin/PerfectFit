using PerfectFit.Client.Core.Models.Requests;
using PerfectFit.Client.Core.Models.Responses.Accounts;
using PerfectFit.Client.Core.Models.Responses.Activities;

namespace PerfectFit.Client.Core.Http.Accounts;

public sealed class AccountHttpClient(HttpClient httpClient) : ApiHttpClientBase(httpClient), IAccountHttpClient
{
    public async Task<Account> GetAccountAsync(CancellationToken ct = default)
    {
        return await SendForJsonAsync<Account>(HttpMethod.Get, "account", null, ct) ?? Account.Default;
    }

    public Task UpdatePasswordAsync(UpdatePassword request, CancellationToken ct = default)
    {
        return SendForRawAsync(HttpMethod.Put, "account", request, ct);
    }

    public Task UpdatePersonalInformationAsync(UpdatePersonalInformation request, CancellationToken ct = default)
    {
        return SendForRawAsync(HttpMethod.Put, "account/personalinfo", request, ct);
    }

    public Task AddAnthropometryAsync(AddAnthropometry request, CancellationToken ct = default)
    {
        return SendForRawAsync(HttpMethod.Post, "account/anthropometry", request, ct);
    }

    public Task ClearAllAnthropometriesAsync(CancellationToken ct = default)
    {
        return SendForRawAsync(HttpMethod.Delete, "account/anthropometry", null, ct);
    }

    public async Task<List<Activity>> GetActivitiesAsync(DateOnly activityDate, CancellationToken ct = default)
    {
        return await SendForJsonAsync<List<Activity>>(HttpMethod.Get, $"account/activities?date={activityDate:yyyy/MM/dd}", null,ct) ?? [];
    }
}
