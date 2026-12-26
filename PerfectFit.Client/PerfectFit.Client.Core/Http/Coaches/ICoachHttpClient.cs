using PerfectFit.Client.Core.Models.Requests;
using PerfectFit.Client.Core.Models.Responses.Coaches;

namespace PerfectFit.Client.Core.Http.Coaches;

public interface ICoachHttpClient
{
    Task<List<Coach>> GetAllCoachesAsync(CancellationToken ct = default);
    Task<Coach?> GetSelectedCoachAsync(CancellationToken ct = default);
    Task<Guid> SetCoachAsync(Guid coachId, CancellationToken ct = default);
    Task RemoveCoachAsync(CancellationToken ct = default);
    Task RateCoachAsync(AddRating request, CancellationToken ct = default);
}
