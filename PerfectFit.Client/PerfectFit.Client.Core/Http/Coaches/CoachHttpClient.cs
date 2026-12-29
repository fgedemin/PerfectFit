using PerfectFit.Client.Core.Models.Requests;
using PerfectFit.Client.Core.Models.Responses.Coaches;
using UnflattenedCoach = PerfectFit.Client.Core.Models.Responses.Coaches.Unflattened.Coach;

namespace PerfectFit.Client.Core.Http.Coaches;

public sealed class CoachHttpClient(HttpClient httpClient) : ApiHttpClientBase(httpClient), ICoachHttpClient
{
    public async Task<List<Coach>> GetAllCoachesAsync(CancellationToken ct = default)
    {
        var unflattened = await SendForJsonAsync<List<UnflattenedCoach>>(HttpMethod.Get, "coach", null, ct);

        return unflattened?.Select(Coach.Flatten).ToList() ?? [];
    }

    public async Task<Coach?> GetSelectedCoachAsync(CancellationToken ct = default)
    {
        var unflattened = await SendForJsonAsync<UnflattenedCoach>(HttpMethod.Get, "coach/selected", null, ct);

        return unflattened is null ? null : Coach.Flatten(unflattened);
    }

    public async Task<Guid> SetCoachAsync(Guid coachId, CancellationToken ct = default)
    {
        return await SendForJsonAsync<Guid>(HttpMethod.Post, $"coach?id={coachId}", null, ct);
    }

    public Task RemoveCoachAsync(CancellationToken ct = default)
    {
        return SendForRawAsync(HttpMethod.Delete, "coach", null, ct);
    }

    public Task RateCoachAsync(AddRating request, CancellationToken ct = default)
    {
        return SendForRawAsync(HttpMethod.Put, "coach/rate", request, ct);
    }
}
