using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using PerfectFit.API.Extensions;
using PerfectFit.API.Models;
using PerfectFit.API.Models.WorkoutSession;
using PerfectFit.Domain.Entities.Workouts;
using PerfectFit.Persistence;
using System.Collections.Generic;
using System.Linq;
using System.Threading;
using System.Threading.Tasks;

namespace PerfectFit.API.Controllers
{
    [Authorize]
    [Route("[controller]")]
    [ApiController]
    public class WorkoutController : DataAccessController
    {
        public WorkoutController(IDbContextFactory<PerfectFitContext> contextFactory) : base(contextFactory) { }

        [HttpGet("plans")]
        public async Task<IActionResult> GetWorkoutPlansAsync(CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .Include(e => e.SelectedCoach)
                .ThenInclude(e => e.PreferredWorkoutPlans)
                .ThenInclude(e => e.WorkoutPlan)
                .ThenInclude(e => e.WorkoutRoutines)
                .ThenInclude(e => e.WorkoutRoutine)
                .ThenInclude(e => (e as ActivityWorkoutRoutine).Workout)
                .GetAsync(AccountID, cancellationToken);

            if (!account.HasCoachSelected())
                return NoContent();

            return Ok(new { account.SelectedCoach.ID, account.SelectedCoach.PreferredWorkoutPlans });
        }

        [HttpGet]
        public async Task<IActionResult> GetAllWorkoutPlansAsync(CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            var workoutPlans = await context.WorkoutPlans
                .Include(e => e.WorkoutRoutines)
                .ThenInclude(e => e.WorkoutRoutine)
                .ThenInclude(e => (e as ActivityWorkoutRoutine).Workout)
                .ToListAsync(cancellationToken);


            return Ok(workoutPlans);
        }

        [HttpPost]
        public async Task<IActionResult> RecordWorkoutSession([FromBody]WorkoutSessionModel model, CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            var account = await context
                .Accounts
                .GetAsync(AccountID, cancellationToken);

            if (account == null)
                return BadRequest(new ErrorResponse("Account does not Exist!"));

            var workoutSession = new WorkoutSession();

            foreach(var details in model.Details)
            {
                if (details.Duration > 0)
                {
                    var workoutRoutine = await context.WorkoutRoutines.GetAsync(details.WorkoutRoutineID, cancellationToken);

                    workoutSession.AddWorkoutRoutine(workoutRoutine, details.Duration);
                }
            }

            if (workoutSession.Details.Any())
            {
                account.AddWorkoutSession(workoutSession);

                await context.SaveChangesAsync(cancellationToken);

                return Ok();
            }

            return NoContent();
        }
    }
}
