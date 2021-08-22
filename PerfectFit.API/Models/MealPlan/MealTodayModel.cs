using PerfectFit.API.Models.Attributes;

namespace PerfectFit.API.Models.MealPlan
{
    public class MealTodayModel
    {
        [MealType(ErrorMessage = "Invalid Meal Type!")]
        public int MealType { get; set; }
    }
}
