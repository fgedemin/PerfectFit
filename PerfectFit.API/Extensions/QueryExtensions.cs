using Microsoft.EntityFrameworkCore;
using PerfectFit.API.Models.Criterias;
using PerfectFit.Domain.Entities.Accounts;
using PerfectFit.Domain.Entities.CalorieTrackers;
using PerfectFit.Domain.Entities.Foods;
using PerfectFit.Domain.Entities.MealPlans;
using PerfectFit.Persistence;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Linq.Expressions;
using System.Threading;
using System.Threading.Tasks;

namespace PerfectFit.API.Extensions
{
    public static class QueryExtensions
    {
        public static IQueryable<Account> IncludeRefreshTokens(this IQueryable<Account> query)
            => query.Include(e => e.RefreshTokens);

        public static IQueryable<Account> IncludeAnthropometries(this IQueryable<Account> query) 
            => query.Include(e => e.Anthropometries);

        public static IQueryable<Account> IncludeSelectedCoach(this IQueryable<Account> query)
            => query.Include(e => e.SelectedCoach);

        // HACK: Refactor if necessary
        public static IQueryable<Account> IncludeCalorieTrackers(this IQueryable<Account> query, bool filterCalorieTrackerToday = false)
        {
            Expression<Func<Account, IEnumerable<CalorieTracker>>> calorieTrackerPredicate =
                filterCalorieTrackerToday
                ? e => e.CalorieTrackers.Where(e => e.DateRecorded.Date == DateTime.Today)
                : e => e.CalorieTrackers;

            return query.Include(calorieTrackerPredicate);
        }

        // HACK: Refactor if necessary
        public static IQueryable<Account> IncludeSelectedMealPlan(this IQueryable<Account> query, MealPlanCriteria includeCriteria)
        {
            IQueryable<Account> outputQuery = null;
            var today = DateTime.Today;

            var includeMealPlanQuery = query.Include(e => e.SelectedMealPlan);
            outputQuery = includeMealPlanQuery;

            if (includeCriteria.HasFlag(MealPlanCriteria.IncludeRatings))
            {
                var includeRatingsQuery = includeMealPlanQuery.ThenInclude(e => e.Ratings);
                outputQuery = includeRatingsQuery;
            }

            if (includeCriteria.HasFlag(MealPlanCriteria.IncludeMeals))
            {
                Expression<Func<MealPlan, IEnumerable<Meal>>> filterMealPredicate =
                    includeCriteria.HasFlag(MealPlanCriteria.FilterMealToday)
                    ? e => e.Meals.Where(e => e.DayOfWeek == today.DayOfWeek)
                    : e => e.Meals;

                var filterMealQuery = includeCriteria.HasFlag(MealPlanCriteria.IncludeRatings)
                    ? outputQuery.Include(e => e.SelectedMealPlan).ThenInclude(filterMealPredicate)
                    : includeMealPlanQuery.ThenInclude(filterMealPredicate);
                outputQuery = filterMealQuery;

                if (includeCriteria.HasFlag(MealPlanCriteria.IncludeMealContent))
                {
                    var includeMealContentQuery = filterMealQuery
                        .ThenInclude(e => e.Servings)
                        .ThenInclude(e => e.Food);
                    outputQuery = includeMealContentQuery;
                }
            }

            return outputQuery;
        }

        public static async Task<Account> GetAsync(this IQueryable<Account> query, Guid id, CancellationToken cancellationToken = default)
            => await query.FirstAsync(e => e.ID == id, cancellationToken);

        public static async Task<Account> GetByRefreshTokenAsync(this IQueryable<Account> query, string refreshToken, CancellationToken cancellationToken = default)
            => await query
            .FirstOrDefaultAsync(e => e.RefreshTokens
            .Any(t => t.Value == refreshToken), 
                cancellationToken);

        public static async Task<Account> GetByEmailAddressAsync(this IQueryable<Account> query, string emailAddress, CancellationToken cancellationToken = default)
            => await query
            .FirstOrDefaultAsync(e => e.EmailAddress == emailAddress.Trim(),
                cancellationToken);

        public static async Task<bool> ContainsExistingEmailAddressAsync(this IQueryable<Account> query, string emailAddress, CancellationToken cancellationToken = default)
            => await query
            .AnyAsync(e => e.EmailAddress == emailAddress.Trim(),
                cancellationToken);

        public static async Task<MealPlan> GetAsync(this IQueryable<MealPlan> query, Guid id, CancellationToken cancellationToken = default)
            => await query.FirstAsync(e => e.ID == id, cancellationToken);
        
    }
}
