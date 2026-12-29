using PerfectFit.Client.Core.Models.Responses.WorkoutPlans;

namespace PerfectFit.Client.Core.Features.Workouts;

public sealed record WorkoutPlansResult(bool HasSelectedCoach, List<WorkoutPlan> Plans);
