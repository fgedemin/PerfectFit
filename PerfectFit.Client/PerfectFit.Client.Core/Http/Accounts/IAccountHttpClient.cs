using PerfectFit.Client.Core.Models.Requests;
using PerfectFit.Client.Core.Models.Responses.Accounts;
using PerfectFit.Client.Core.Models.Responses.Activities;

namespace PerfectFit.Client.Core.Http.Accounts;

public interface IAccountHttpClient
{
    Task<Account> GetAccountAsync(CancellationToken ct = default);
    Task UpdatePasswordAsync(UpdatePassword request, CancellationToken ct = default);
    Task UpdatePersonalInformationAsync(UpdatePersonalInformation request, CancellationToken ct = default);
    Task AddAnthropometryAsync(AddAnthropometry request, CancellationToken ct = default);
    Task ClearAllAnthropometriesAsync(CancellationToken ct = default);
    Task<List<Activity>> GetActivitiesAsync(DateOnly activityDate, CancellationToken ct = default);
}
