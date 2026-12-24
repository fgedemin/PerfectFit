using System;
using System.Collections.Generic;
using System.Text;

namespace PerfectFit.UI.Helpers
{
    public static class CacheConstants
    {
        public static TimeSpan TimeOfExpiry => TimeSpan.FromDays(14);

        public const string SELECTED_MEAL_PLAN_ID = "SelectedMealPlanID";

        public const string CURRENT_DATE = "CurrentDate";

        public const string SELECTED_COACH_ID = "SelectedCoachID";
    }
}
