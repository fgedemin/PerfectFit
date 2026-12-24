using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using PerfectFit.API.Extensions;
using PerfectFit.API.Helpers;
using PerfectFit.API.Models;
using PerfectFit.API.Models.MealPlan;
using PerfectFit.API.Models.Shared;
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
    public class MealPlanController : DataAccessController
    {
        public MealPlanController(IDbContextFactory<PerfectFitContext> contextFactory)
            : base(contextFactory) { }

        #region Meal Plans
        [HttpGet(Name = "GetAllMealPlans")]
        public async Task<IActionResult> GetAllMealPlansAsync(CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            var mealPlans = await context.MealPlans
                .Include(e => e.Ratings)
                .Include(e => e.Meals)
                .ThenInclude(e => e.Servings)
                .ThenInclude(e => e.Food)
                .ToListAsync(cancellationToken);

            if (!mealPlans.Any())
                return NoContent();

            return Ok(mealPlans);
        }

        [HttpGet("coach/preferred")]
        public async Task<IActionResult> FilterMealPlansBySelectedCoachAsync(CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .Include(e => e.SelectedCoach)
                .ThenInclude(e => e.PreferredMealPlans)
                .ThenInclude(e => e.MealPlan)
                .ThenInclude(e => e.Ratings)
                .Include(e => e.SelectedCoach)
                .ThenInclude(e => e.PreferredMealPlans)
                .ThenInclude(e => e.MealPlan)
                .ThenInclude(e => e.Meals)
                .ThenInclude(e => e.Servings)
                .ThenInclude(e => e.Food)
                .GetAsync(AccountID, cancellationToken);

            if (!account.HasCoachSelected())
                return RedirectToAction("GetAllMealPlans");

            var mealPlans = account.SelectedCoach.PreferredMealPlans;

            if (!mealPlans.Any())
                return NoContent();

            return Ok(mealPlans);
        }

        // NOTE: Use GetAccountAsync
        [HttpGet("selected")]
        public async Task<IActionResult> GetSelectedMealPlanAsync(CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .Include(e => e.SelectedMealPlan)
                .ThenInclude(e => e.Ratings)
                .Include(e => e.SelectedMealPlan)
                .ThenInclude(e => e.Meals)
                .ThenInclude(e => e.Servings)
                .ThenInclude(e => e.Food)
                .GetAsync(AccountID, cancellationToken);

            if (!account.HasMealPlanSelected())
                return NoContent();

            return Ok(account.SelectedMealPlan);
        }

        [HttpPost]
        public async Task<IActionResult> SetMealPlanAsync(Guid id, CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .Include(e => e.SelectedMealPlan)
                .GetAsync(AccountID, cancellationToken);

            var mealPlan = await context.MealPlans
                .GetAsync(id, cancellationToken);

            if (mealPlan == null)
                return BadRequest(new ErrorResponse("Meal Plan does not Exist!"));

            account.SelectedMealPlan = mealPlan;

            await context.SaveChangesAsync(cancellationToken);

            return Ok(account.SelectedMealPlan.ID);
        }

        [HttpDelete]
        public async Task<IActionResult> RemoveMealPlanAsync(CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .Include(e => e.SelectedMealPlan)
                .GetAsync(AccountID, cancellationToken);

            account.SelectedMealPlan = null;

            await context.SaveChangesAsync(cancellationToken);

            return Ok();
        }
        #endregion

        #region Meals
        [HttpGet("mealstoday")]
        public async Task<IActionResult> GetMealsTodayAsync(CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .Include(Predicates.ActivitiesToday())
                .Include(e => e.SelectedMealPlan)
                .ThenInclude(Predicates.MealToday())
                .ThenInclude(e => e.Servings)
                .ThenInclude(e => e.Food)
                .GetAsync(AccountID, cancellationToken);

            if (!account.HasMealPlanSelected())
                return NoContent();

            var mealActivities = account.GetMealActivityHistories();
            var meals = account.SelectedMealPlan.Meals;

            var mealsToday = meals.GroupJoin(mealActivities,
                left => left.ID,
                right => right.Meal.ID,
                (left, right) => new { left, right })
                .SelectMany(
                    x => x.right.DefaultIfEmpty(),
                    (x, y) => new { Meal = x.left, IsChecked = x.right.Any() })
                .OrderBy(e => e.Meal.MealType);

            return Ok(new { account.SelectedMealPlan.ID, mealsToday });
        }

        
        [HttpPost("meal")]
        public async Task<IActionResult> RecordMealTodayAsync([FromBody]MealTodayModel model, CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .Include(Predicates.ActivitiesToday())
                .Include(e => e.SelectedMealPlan)
                .ThenInclude(Predicates.MealToday())
                .GetAsync(AccountID, cancellationToken);

            if (!account.HasMealPlanSelected())
                return BadRequest(new ErrorResponse("No Meal Plan is Selected!"));

            var mealToday = account.SelectedMealPlan.Meals
                .GetByMealType(model.MealType);

            if (mealToday == null)
                return BadRequest(new ErrorResponse("Meals of selected meal type does not exist!"));

            if (account.HasMealAlreadyTaken(mealToday))
                return BadRequest(new ErrorResponse("Meal aready taken Today!"));

            account.AddMealTakenToday(mealToday);

            await context.SaveChangesAsync(cancellationToken);

            return Ok();
        }

        [HttpDelete("meal")]
        public async Task<IActionResult> RemoveMealTodayAsync([FromBody]MealTodayModel model, CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .Include(Predicates.ActivitiesToday())
                .Include(e => e.SelectedMealPlan)
                .ThenInclude(Predicates.MealToday())
                .GetAsync(AccountID, cancellationToken);

            if (!account.HasMealPlanSelected())
                return BadRequest(new ErrorResponse("No Meal Plan is Selected!"));

            var mealToday = account.SelectedMealPlan.Meals.FirstOrDefault(e => e.MealType == (MealType)model.MealType);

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
        public async Task<IActionResult> RateMealPlanAsync([FromBody]AddRatingModel model, CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .Include(e => e.SelectedMealPlan)
                .ThenInclude(e => e.Ratings)
                .GetAsync(AccountID, cancellationToken);

            if (!account.HasMealPlanSelected())
                return BadRequest(new ErrorResponse("No Meal Plan is Selected!"));

            account.SelectedMealPlan.SetRating(account.ID, model.Value);

            await context.SaveChangesAsync(cancellationToken);

            return Ok();
        }
        #endregion
    }
}
