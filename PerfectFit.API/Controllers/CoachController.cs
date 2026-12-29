using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using PerfectFit.API.Extensions;
using PerfectFit.API.Models;
using PerfectFit.API.Models.Shared;
using PerfectFit.Domain.Entities.Workouts;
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
    public class CoachController : DataAccessController
    {
        public CoachController(IDbContextFactory<PerfectFitContext> contextFactory)
            : base(contextFactory) { }

        #region Coaches
        [HttpGet]
        public async Task<IActionResult> GetAllCoachesAsync(CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            var coaches = await context.Coaches
                .AsSplitQuery()
                .Include(e => e.Ratings)
                .Include(e => e.PreferredMealPlans)
                .ThenInclude(e => e.MealPlan)
                .ThenInclude(e => e.Meals)
                .ThenInclude(e => e.Servings)
                .ThenInclude(e => e.Food)
                .Include(e => e.PreferredMealPlans)
                .ThenInclude(e => e.MealPlan)
                .ThenInclude(e => e.Ratings)
                .Include(e => e.PreferredWorkoutPlans)
                .ThenInclude(e => e.WorkoutPlan)
                .ThenInclude(e => e.WorkoutRoutines)
                .ThenInclude(e => e.WorkoutRoutine)
                .ThenInclude(e => (e as ActivityWorkoutRoutine).Workout)
                .ToListAsync(cancellationToken);

            if (!coaches.Any())
                return NoContent();

            return Ok(coaches);
        }

        [HttpGet("selected")]
        public async Task<IActionResult> GetSelectedCoachAsync(CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .AsSplitQuery()
                .Include(e => e.SelectedCoach)
                .ThenInclude(e => e.Ratings)
                .Include(e => e.SelectedCoach)
                .ThenInclude(e => e.PreferredMealPlans)
                .ThenInclude(e => e.MealPlan)
                .ThenInclude(e => e.Meals)
                .ThenInclude(e => e.Servings)
                .ThenInclude(e => e.Food)
                .Include(e => e.SelectedCoach)
                .ThenInclude(e => e.PreferredMealPlans)
                .ThenInclude(e => e.MealPlan)
                .ThenInclude(e => e.Ratings)
                .Include(e => e.SelectedCoach)
                .ThenInclude(e => e.PreferredWorkoutPlans)
                .ThenInclude(e => e.WorkoutPlan)
                .ThenInclude(e => e.WorkoutRoutines)
                .ThenInclude(e => e.WorkoutRoutine)
                .ThenInclude(e => (e as ActivityWorkoutRoutine).Workout)
                .GetAsync(AccountID, cancellationToken);

            var selectedCoach = account.SelectedCoach;

            if (selectedCoach == null)
                return NoContent();

            return Ok(selectedCoach);
        }

        [HttpPost]
        public async Task<IActionResult> SetCoachAsync(Guid id, CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .Include(e => e.SelectedCoach)
                .GetAsync(AccountID, cancellationToken);

            var coach = await context.Coaches
                .GetAsync(id, cancellationToken);

            if (coach == null)
                return BadRequest(new ErrorResponse("Coach does not Exist!"));

            account.SelectedCoach = coach;

            await context.SaveChangesAsync(cancellationToken);

            return Ok(account.SelectedCoach.ID);
        }

        [HttpDelete]
        public async Task<IActionResult> RemoveCoachAsync(CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .Include(e => e.SelectedCoach)
                .GetAsync(AccountID, cancellationToken);

            account.SelectedCoach = null;

            await context.SaveChangesAsync(cancellationToken);

            return Ok();
        }
        #endregion

        #region Ratings
        [HttpPut("rate")]
        public async Task<IActionResult> RateCoachAsync([FromBody]AddRatingModel model, CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .Include(e => e.SelectedCoach)
                .ThenInclude(e => e.Ratings)
                .GetAsync(AccountID, cancellationToken);

            if (!account.HasCoachSelected())
                return BadRequest(new ErrorResponse("No Coach is Selected!"));

            account.SelectedCoach.SetRating(account.ID, model.Value);

            await context.SaveChangesAsync(cancellationToken);

            return Ok();
        }
        #endregion
    }
}
