using Microsoft.AspNetCore.Authentication;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using PerfectFit.API.Contracts;
using PerfectFit.API.Extensions;
using PerfectFit.API.Models;
using PerfectFit.API.Models.Requests.Account;
using PerfectFit.API.Services;
using PerfectFit.Domain.Entities.Accounts;
using PerfectFit.Domain.Entities.Activities;
using PerfectFit.Domain.Entities.MealPlans.Enums;
using PerfectFit.Domain.Entities.Workouts;
using PerfectFit.Domain.Extensions;
using PerfectFit.Persistence;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Security.Claims;
using System.Threading;
using System.Threading.Tasks;

// For more information on enabling Web API for empty projects, visit https://go.microsoft.com/fwlink/?LinkID=397860

namespace PerfectFit.API.Controllers
{
    [Authorize]
    [Route("[controller]")]
    [ApiController]
    public class AccountController : DataAccessController
    {
        private readonly ITokenGenerator tokenGenerator;
        private readonly ITokenValidator tokenValidator;

        public AccountController(
            IDbContextFactory<PerfectFitContext> contextFactory,
            ITokenGenerator tokenGenerator,
            ITokenValidator tokenValidator)
            : base(contextFactory)
        {
            this.tokenGenerator = tokenGenerator;
            this.tokenValidator = tokenValidator;
        }

        #region Authentication Routes
        [HttpPost("register")]
        [AllowAnonymous]
        public async Task<IActionResult> RegisterAsync([FromBody]RegisterAccountModel model, CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            var isEmailAddressRegistered = await context.Accounts
                .IsEmailAddressRegisteredAsync(model.EmailAddress, cancellationToken);

            if (isEmailAddressRegistered)
                return BadRequest(new ErrorResponse("E-Mail Address is already Registered!"));

            var account = (model.EmailAddress, model.Password, (model.FullName, model.Gender, model.BirthDate));

            context.Accounts.Add(account);

            await context.SaveChangesAsync(cancellationToken);

            return Ok();
        }

        [HttpPost("login")]
        [AllowAnonymous]
        public async Task<IActionResult> LoginAsync([FromBody]LoginAccountModel model, CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .GetByLoginCredentialsAsync(model.EmailAddress, model.Password, cancellationToken);

            if (account == null)
                return BadRequest(new ErrorResponse("Invalid Login Credentials!"));

            var accessToken = tokenGenerator.GenerateAccessToken(account.ID);
            var refreshToken = tokenGenerator.GenerateRefreshToken();

            account.AddRefreshToken(refreshToken);

            await context.SaveChangesAsync(cancellationToken);

            return Ok(new { accessToken, refreshToken });
        }

        [HttpPut("refresh")]
        [AllowAnonymous]
        public async Task<IActionResult> RefreshTokenAsync(string token, CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            if (!tokenValidator.IsRefreshTokenValid(token))
                return BadRequest("Invalid Refresh Token!");

            var account = await context.Accounts
                .Include(e => e.RefreshTokens)
                .GetByRefreshTokenAsync(token, cancellationToken);

            if (account == null)
                return BadRequest(new ErrorResponse("Invalid Refresh Token!"));

            account.RemoveRefreshToken(token);

            var accessToken = tokenGenerator.GenerateAccessToken(account.ID);
            var refreshToken = tokenGenerator.GenerateRefreshToken();

            account.AddRefreshToken(refreshToken);

            await context.SaveChangesAsync(cancellationToken);

            return Ok(new { accessToken, refreshToken });
        }

        [HttpDelete("logout")]
        public async Task<IActionResult> LogoutAsync(CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .Include(e => e.RefreshTokens)
                .GetAsync(AccountID, cancellationToken);

            account.ClearRefreshTokens();

            await context.SaveChangesAsync(cancellationToken);

            return Ok();
        }
        #endregion

        #region Account Info Routes
        [HttpGet]
        public async Task<IActionResult> GetAccountAsync(CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .Include(e => e.Anthropometries)
                .Include(e => e.SelectedMealPlan)
                .ThenInclude(e => e.Ratings)
                .Include(e => e.SelectedMealPlan)
                .ThenInclude(e => e.Meals)
                .ThenInclude(e => e.Servings)
                .ThenInclude(e => e.Food)
                .Include(e => e.SelectedCoach)
                .ThenInclude(e => e.PreferredWorkoutPlans)
                .ThenInclude(e => e.WorkoutPlan)
                .ThenInclude(e => e.WorkoutRoutines)
                .ThenInclude(e => e.WorkoutRoutine)
                .ThenInclude(e => (e as ActivityWorkoutRoutine).Workout)
                .Include(e => e.SelectedCoach)
                .ThenInclude(e => e.Ratings)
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

            return Ok(account);
        }

        [HttpPut]
        public async Task<IActionResult> UpdatePasswordAsync([FromBody] UpdatePasswordModel model, CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .GetAsync(AccountID, cancellationToken);

            if (!account.IsPasswordMatch(model.OldPassword))
                return BadRequest(new ErrorResponse("Current Password does not match with the Password entered!"));

            account.Password = model.NewPassword;

            await context.SaveChangesAsync(cancellationToken);

            return Ok();
        }

        [HttpPut("personalinfo")]
        public async Task<IActionResult> UpdatePersonalInformationAsync([FromBody]UpdatePersonalInformationModel model, CancellationToken cancellationToken = default)
        { 
            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .GetAsync(AccountID, cancellationToken);

            account.PersonalInformation = (model.FullName, model.Gender, model.BirthDate);

            await context.SaveChangesAsync(cancellationToken);

            return Ok();
        }

        // NOTE: Use GetAccountAsync
        [HttpGet("anthropometry")]
        public async Task<IActionResult> GetAllAnthropometriesAsync(CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .Include(e => e.Anthropometries)
                .GetAsync(AccountID, cancellationToken);

            var anthropometries = account.Anthropometries;

            if (!anthropometries.Any())
                return NoContent();

            return Ok(anthropometries);
        }

        [HttpPost("anthropometry")]
        public async Task<IActionResult> AddAnthropometryRecordAsync([FromBody]AddAnthropometryModel model, CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .GetAsync(AccountID, cancellationToken);

            account.AddAnthropometry(model.Height, model.Weight);

            await context.SaveChangesAsync(cancellationToken);

            return Ok();
        }

        [HttpDelete("anthropometry")]
        public async Task<IActionResult> ClearAllAnthropometriesAsync(CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .Include(e => e.Anthropometries)
                .GetAsync(AccountID, cancellationToken);

            account.ClearAnthropometries();

            await context.SaveChangesAsync(cancellationToken);

            return Ok();
        }

        // NOTE: Use GetAccountAsync
        [HttpGet("activities")]
        public async Task<IActionResult> GetActivities(CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .Include(e => e.Activities)
                .ThenInclude(e => (e as MealActivity).Meal)
                .ThenInclude(e => e.Servings)
                .ThenInclude(e => e.Food)
                .Include(e => e.Activities)
                .ThenInclude(e => (e as WorkoutSessionActivity).WorkoutSession)
                .ThenInclude(e => e.Details)
                .ThenInclude(e => e.WorkoutRoutine)
                .ThenInclude(e => (e as ActivityWorkoutRoutine).Workout)
                .GetAsync(AccountID, cancellationToken);

            var activities = account.Activities;

            if (!activities.Any())
                return NoContent();

            return Ok(activities);
        }
        #endregion
    }
}
