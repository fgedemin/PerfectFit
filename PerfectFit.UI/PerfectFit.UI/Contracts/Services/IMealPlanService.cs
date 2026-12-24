using PerfectFit.UI.Models.Requests;
using PerfectFit.UI.Models.Responses.MealPlans;
using System;
using System.Collections.Generic;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.UI.Contracts.Services
{
    public interface IMealPlanService
    {
        Task<List<MealPlan>> GetAllMealPlansAsync(bool forceRefresh = false);

        Task<MealPlan> GetSelectedMealPlanAsync(bool forceRefresh = false);

        Task SetMealPlanAsync(Guid mealPlanID);

        Task RemoveMealPlanAsync();

        Task<List<MarkedMeal>> GetMealsTodayAsync(bool forceRefresh = false);

        Task TakeMealTodayAsync(MealToday mealToday);

        Task RemoveMealTodayAsync(MealToday mealToday);

        Task RateMealPlanAsync(AddRating addRating);
    }
}
