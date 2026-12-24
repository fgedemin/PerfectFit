using PerfectFit.UI.Models.Requests;
using PerfectFit.UI.Models.Responses.Coaches;
using System;
using System.Collections.Generic;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.UI.Contracts.Services
{
    public interface ICoachService
    {
        Task<List<Coach>> GetAllCoachesAsync(bool forceRefresh = false);

        Task<Coach> GetSelectedCoachAsync(bool forceRefresh = false);

        Task SetCoachAsync(Guid coachID);

        Task RemoveCoachAsync();

        Task RateCoachAsync(AddRating addRating);
    }
}
