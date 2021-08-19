using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using PerfectFit.API.Extensions;
using PerfectFit.API.Models;
using PerfectFit.API.Models.Criterias;
using PerfectFit.API.Models.Requests.Account;
using PerfectFit.API.Models.Requests.MealPlan;
using PerfectFit.Domain.Entities.CalorieTrackers;
using PerfectFit.Domain.Entities.MealPlans.Enums;
using PerfectFit.Persistence;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Security.Claims;
using System.Threading;
using System.Threading.Tasks;

namespace PerfectFit.API.Controllers
{
    [Authorize]
    [ApiController]
    [Route("[controller]")]
    public class MealPlanController : ControllerBase
    {
        private readonly IDbContextFactory<PerfectFitContext> contextFactory;

        public MealPlanController(IDbContextFactory<PerfectFitContext> contextFactory)
        {
            this.contextFactory = contextFactory;
        }

        #region Meal Plans
        // 
        [HttpGet]
        public async Task<IActionResult> GetSelectedMealPlanAsync(CancellationToken cancellationToken = default)
        {
            var accountID = GetAccountIDFromToken();

            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .IncludeSelectedMealPlan(MealPlanCriteria.IncludeMeals | MealPlanCriteria.IncludeMealContent)
                .GetAsync(accountID, cancellationToken);

            return Ok(account.SelectedMealPlan);
        }
        [HttpPost]
        public async Task<IActionResult> SetMealPlanAsync([FromBody] SetMealPlanRequest request, CancellationToken cancellationToken = default)
        {
            var accountID = GetAccountIDFromToken();

            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .IncludeSelectedMealPlan(MealPlanCriteria.None)
                .GetAsync(accountID, cancellationToken);

            var mealPlan = await context.MealPlans
                .GetAsync(request.MealPlanID, cancellationToken);

            if (mealPlan == null)
                return BadRequest(new ErrorResponse("Meal Plan does not Exist!"));

            account.SelectedMealPlan = mealPlan;

            await context.SaveChangesAsync(cancellationToken);

            return Ok();
        }

        [HttpDelete]
        public async Task<IActionResult> RemoveMealPlanAsync(CancellationToken cancellationToken = default)
        {
            var accountID = GetAccountIDFromToken();

            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .IncludeSelectedMealPlan(MealPlanCriteria.None)
                .GetAsync(accountID, cancellationToken);

            account.SelectedMealPlan = null;

            await context.SaveChangesAsync(cancellationToken);

            return Ok();
        }
        #endregion

        #region Meals
        [HttpGet("mealstoday")]
        [Obsolete("Use GetAccountAsync instead, and perform filter queries on Client layer")]
        public async Task<IActionResult> GetMealsTodayAsync(CancellationToken cancellationToken = default)
        {
            var accountID = GetAccountIDFromToken();
            var today = DateTime.Today;

            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .IncludeCalorieTrackers(filterCalorieTrackerToday: true)
                .IncludeSelectedMealPlan(MealPlanCriteria.IncludeMeals | MealPlanCriteria.FilterMealToday | MealPlanCriteria.IncludeMealContent)
                .GetAsync(accountID, cancellationToken);

            if (!account.HasMealPlanSelected())
                return NoContent();

            var mealCalorieTrackers = account.MealCalorieTrackers;
            var meals = account.SelectedMealPlan.Meals;

            var result = meals.GroupJoin(mealCalorieTrackers,
                left => left.ID,
                right => right.Meal.ID,
                (left, right) => new { left, right })
                .SelectMany(
                    x => x.right.DefaultIfEmpty(),
                    (x, y) => new { Meal = x.left, IsChecked = x.right.Any() });

            return Ok(result);
        }

        
        [HttpPost("meal")]
        public async Task<IActionResult> RecordMealTodayAsync([FromBody]MealTodayRequest request, CancellationToken cancellationToken = default)
        {
            var accountID = GetAccountIDFromToken();
            var today = DateTime.Today;

            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .IncludeCalorieTrackers(filterCalorieTrackerToday: true)
                .IncludeSelectedMealPlan(MealPlanCriteria.IncludeMeals | MealPlanCriteria.FilterMealToday)
                .GetAsync(accountID, cancellationToken);

            if (!account.HasMealPlanSelected())
                return BadRequest(new ErrorResponse("No Meal Plan is Selected!"));

            var mealToday = account.SelectedMealPlan.Meals.FirstOrDefault(e => e.MealType == (MealType)request.MealType);

            if (mealToday == null)
                return BadRequest(new ErrorResponse("Meals of selected meal type does not exist!"));

            if (account.HasMealAlreadyTaken(mealToday))
                return BadRequest(new ErrorResponse("Meal aready taken Today!"));

            account.AddMealTakenToday(mealToday);

            await context.SaveChangesAsync(cancellationToken);

            return Ok();
        }

        [HttpDelete("meal")]
        public async Task<IActionResult> RemoveMealTodayAsync([FromBody]MealTodayRequest request, CancellationToken cancellationToken = default)
        {
            var accountID = GetAccountIDFromToken();
            var today = DateTime.Today;

            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .IncludeCalorieTrackers(filterCalorieTrackerToday: true)
                .IncludeSelectedMealPlan(MealPlanCriteria.IncludeMeals | MealPlanCriteria.FilterMealToday)
                .GetAsync(accountID, cancellationToken);

            if (!account.HasMealPlanSelected())
                return BadRequest(new ErrorResponse("No Meal Plan is Selected!"));

            var mealToday = account.SelectedMealPlan.Meals.FirstOrDefault(e => e.MealType == (MealType)request.MealType);

            if (mealToday == null)
                return BadRequest(new ErrorResponse("Meals of selected meal type does not exist!"));

            if (!account.HasMealAlreadyTaken(mealToday))
                return BadRequest(new ErrorResponse("Meal is not yet taken today!"));

            account.RemoveMealTakenToday(mealToday);

            await context.SaveChangesAsync(cancellationToken);

            return Ok();
        }
        #endregion

        #region Ratings
        [HttpPut("rate")]
        public async Task<IActionResult> RateMealPlanAsync([FromBody]RateMealPlanRequest request, CancellationToken cancellationToken = default)
        {
            var accountID = GetAccountIDFromToken();

            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .IncludeSelectedMealPlan(MealPlanCriteria.IncludeRatings)
                .GetAsync(accountID, cancellationToken);


            account.SelectedMealPlan.SetRating(account.ID, request.Value);

            await context.SaveChangesAsync(cancellationToken);

            return Ok();
        }
        #endregion
        private Guid GetAccountIDFromToken()
        {
            return new Guid(HttpContext.User.FindFirstValue("AccountID"));
        }
    }
}
