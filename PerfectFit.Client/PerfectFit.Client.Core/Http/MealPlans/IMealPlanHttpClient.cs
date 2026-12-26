using PerfectFit.Client.Core.Models.Requests;
using PerfectFit.Client.Core.Models.Responses.MealPlans;

namespace PerfectFit.Client.Core.Http.MealPlans;

public interface IMealPlanHttpClient
{
    Task<List<MealPlan>> GetAllMealPlansAsync(CancellationToken ct = default);
    Task<MealPlan?> GetSelectedMealPlanAsync(CancellationToken ct = default);
    Task<Guid> SetMealPlanAsync(Guid mealPlanId, CancellationToken ct = default);
    Task RemoveMealPlanAsync(CancellationToken ct = default);
    Task<MealsToday?> GetMealsTodayAsync(CancellationToken ct = default);
    Task TakeMealTodayAsync(MealToday request, CancellationToken ct = default);
    Task RemoveMealTodayAsync(MealToday request, CancellationToken ct = default);
    Task RateMealPlanAsync(AddRating request, CancellationToken ct = default);
}
