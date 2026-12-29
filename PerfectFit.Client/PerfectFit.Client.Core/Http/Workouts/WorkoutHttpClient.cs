using PerfectFit.Client.Core.Models.Responses.WorkoutPlans;
using System.Net;
using System.Text.Json;
using UnflattenedCoachWorkoutPlan = PerfectFit.Client.Core.Models.Responses.WorkoutPlans.Unflattened.CoachPreferredWorkoutPlan;
using RequestWorkoutSession = PerfectFit.Client.Core.Models.Requests.WorkoutSession;

namespace PerfectFit.Client.Core.Http.Workouts;

public sealed class WorkoutHttpClient(HttpClient httpClient) : ApiHttpClientBase(httpClient), IWorkoutHttpClient
{
    public async Task<CoachPreferredWorkoutPlan?> GetWorkoutPlansAsync(CancellationToken ct = default)
    {
        using var request = CreateRequest(HttpMethod.Get, "workout/plans");
        using var response = await HttpClient.SendAsync(request, ct);
        var rawJson = await response.Content.ReadAsStringAsync(ct);

        EnsureSuccess(response, rawJson);

        if (response.StatusCode is HttpStatusCode.NoContent || string.IsNullOrWhiteSpace(rawJson))
        {
            return null;
        }

        var unflattened = JsonSerializer.Deserialize<UnflattenedCoachWorkoutPlan>(rawJson, SerializerOptions);
        return unflattened is null ? null : CoachPreferredWorkoutPlan.Flatten(unflattened);
    }

    public Task AddWorkoutSessionAsync(RequestWorkoutSession request, CancellationToken ct = default)
    {
        return SendForRawAsync(HttpMethod.Post, "workout", request, ct);
    }
}
