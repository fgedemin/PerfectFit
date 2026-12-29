using PerfectFit.Client.Core.Models.Responses.WorkoutPlans;
using RequestWorkoutSession = PerfectFit.Client.Core.Models.Requests.WorkoutSession;

namespace PerfectFit.Client.Core.Http.Workouts;

public interface IWorkoutHttpClient
{
    Task<CoachPreferredWorkoutPlan?> GetWorkoutPlansAsync(CancellationToken ct = default);
    Task AddWorkoutSessionAsync(RequestWorkoutSession request, CancellationToken ct = default);
}
