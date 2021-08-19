using Ardalis.GuardClauses;
using PerfectFit.Domain.Entities.CalorieTrackers;
using PerfectFit.Domain.Entities.MealPlans;
using PerfectFit.Domain.Entities.MealPlans.Enums;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Text.RegularExpressions;
using System.Threading.Tasks;

namespace PerfectFit.Domain.Extensions
{
    public static class GuardExtensions
    {
        public static char InvalidGender(this IGuardClause guardClause, char input, string parameterName)
        {
            const string genderInput = "MmFf";

            return genderInput.Contains(input) ? input : throw new ArgumentException(
                message: "Invalid Gender Input!",
                paramName: parameterName);
        }

        public static DateTime LessThanDateToday(this IGuardClause guardClause, DateTime input, string parameterName)
        {
            var today = DateTime.Now.Date;

            return today > input.Date ? input : throw new ArgumentException(
                message: "Date should not be more than today's date",
                paramName: parameterName);
        }

        public static string InvalidPasswordRequirements(this IGuardClause guardClause, string input, string parameterName)
        {
            Guard.Against.NullOrWhiteSpace(input, parameterName);

            var conditions = new Regex[]
            {
                new Regex(@"[0-9]+"),
                new Regex(@"[A-Z]+"),
                 new Regex(@".{8,32}")
            };

            return conditions.All(e => e.IsMatch(input)) ? input : throw new ArgumentException(
                message: "Invalid Password Requirements",
                paramName: parameterName);
        }

        public static void NoMealPlanSelected(this IGuardClause guardClause, MealPlan mealPlan, string parameterName)
        {
            if (mealPlan == null)
                throw new ArgumentNullException(
                    paramName: parameterName,
                    message: "No Meal Plan Selected!");
        }
    }
}
