using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using PerfectFit.API.Extensions;
using PerfectFit.API.Models;
using PerfectFit.Domain.Entities.Workouts;
using PerfectFit.Persistence;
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
                .ThenInclude(e => (e as ActivityWorkoutRoutine).Workout)
                .GetAsync(AccountID, cancellationToken);

            if (!account.HasCoachSelected())
                return BadRequest(new ErrorResponse("No Coach is Selected!"));

            var workoutPlans = account.SelectedCoach.PreferredWorkoutPlans;

            return Ok(workoutPlans);
        }
    }
}
