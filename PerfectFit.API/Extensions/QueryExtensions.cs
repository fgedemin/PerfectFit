using Microsoft.EntityFrameworkCore;
using PerfectFit.Domain.Common;
using PerfectFit.Domain.Entities.Accounts;
using PerfectFit.Domain.Entities.Coaches;
using PerfectFit.Domain.Entities.Foods;
using PerfectFit.Domain.Entities.MealPlans;
using PerfectFit.Domain.Entities.MealPlans.Enums;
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
        public static async Task<T> GetAsync<T>(this IQueryable<T> query, Guid id, CancellationToken cancellationToken = default) where T : Entity
            => await query.FirstOrDefaultAsync(e => e.ID == id, cancellationToken);

        public static async Task<Account> GetByRefreshTokenAsync(this IQueryable<Account> query, string refreshToken, CancellationToken cancellationToken = default)
            => await query
            .FirstOrDefaultAsync(e => e.RefreshTokens
            .Any(t => t.Value == refreshToken), 
                cancellationToken);

        public static async Task<Account> GetByLoginCredentialsAsync(this IQueryable<Account> query, string emailAddress, string password, CancellationToken cancellationToken = default)
            => await query
            .FirstOrDefaultAsync(e => e.EmailAddress == emailAddress.Trim() && e.Password == password.Trim(),
                cancellationToken);

        public static async Task<bool> IsEmailAddressRegisteredAsync(this IQueryable<Account> query, string emailAddress, CancellationToken cancellationToken = default)
            => await query
            .AnyAsync(e => e.EmailAddress == emailAddress.Trim(),
                cancellationToken);

        public static Meal GetByMealType(this IEnumerable<Meal> query, int mealType)
            => query
            .FirstOrDefault(e => e.MealType == (MealType)mealType);
        
    }
}
