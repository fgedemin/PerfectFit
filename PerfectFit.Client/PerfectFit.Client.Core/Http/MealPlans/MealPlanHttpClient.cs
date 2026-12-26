using PerfectFit.Client.Core.Models.Requests;
using PerfectFit.Client.Core.Models.Responses.MealPlans;

namespace PerfectFit.Client.Core.Http.MealPlans;

public sealed class MealPlanHttpClient(HttpClient httpClient) : ApiHttpClientBase(httpClient), IMealPlanHttpClient
{
    public async Task<List<MealPlan>> GetAllMealPlansAsync(CancellationToken ct = default)
    {
        return await SendForJsonAsync<List<MealPlan>>(HttpMethod.Get, "mealplan", null, ct) ?? [];
    }

    public Task<MealPlan?> GetSelectedMealPlanAsync(CancellationToken ct = default)
    {
        return SendForJsonAsync<MealPlan>(HttpMethod.Get, "mealplan/selected", null, ct);
    }

    public async Task<Guid> SetMealPlanAsync(Guid mealPlanId, CancellationToken ct = default)
    {
        return await SendForJsonAsync<Guid>(HttpMethod.Post, $"mealplan?id={mealPlanId}", null, ct);
    }

    public Task RemoveMealPlanAsync(CancellationToken ct = default)
    {
        return SendForRawAsync(HttpMethod.Delete, "mealplan", null, ct);
    }

    public Task<MealsToday?> GetMealsTodayAsync(CancellationToken ct = default)
    {
        return SendForJsonAsync<MealsToday>(HttpMethod.Get, "mealplan/mealstoday", null, ct);
    }

    public Task TakeMealTodayAsync(MealToday request, CancellationToken ct = default)
    {
        return SendForRawAsync(HttpMethod.Post, "mealplan/meal", request, ct);
    }

    public Task RemoveMealTodayAsync(MealToday request, CancellationToken ct = default)
    {
        return SendForRawAsync(HttpMethod.Delete, "mealplan/meal", request, ct);
    }

    public Task RateMealPlanAsync(AddRating request, CancellationToken ct = default)
    {
        return SendForRawAsync(HttpMethod.Put, "mealplan/rate", request, ct);
    }
}
