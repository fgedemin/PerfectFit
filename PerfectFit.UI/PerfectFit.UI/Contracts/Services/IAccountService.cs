using PerfectFit.UI.Models.Requests;
using PerfectFit.UI.Models.Responses.Accounts;
using PerfectFit.UI.Models.Responses.Activities;
using System;
using System.Collections.Generic;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace PerfectFit.UI.Contracts.Services
{
    public interface IAccountService
    {
        Task<Account> GetAccountAsync(bool forceRefresh = false);
        Task UpdatePasswordAsync(UpdatePassword request);
        Task UpdatePersonalInformationAsync(UpdatePersonalInformation request);
        Task AddAnthropometryAsync(AddAnthropometry anthropometry);
        Task ClearAllAnthropometriesAsync();
        Task<List<Activity>> GetActivitiesAsync(DateTime activityDate);
    }
}
