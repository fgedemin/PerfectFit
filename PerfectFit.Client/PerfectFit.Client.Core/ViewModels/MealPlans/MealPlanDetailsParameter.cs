using PerfectFit.Client.Core.Models.Responses.MealPlans;

namespace PerfectFit.Client.Core.ViewModels.MealPlans;

public sealed record MealPlanDetailsParameter(MealPlan MealPlan, Guid? SelectedMealPlanId);
