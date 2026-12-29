using Microsoft.AspNetCore.Authentication;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Identity;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using PerfectFit.API.Contracts;
using PerfectFit.API.Extensions;
using PerfectFit.API.Models;
using PerfectFit.API.Models.Account;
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
        private readonly IPasswordHasher<Account> passwordHasher;

        public AccountController(
            IDbContextFactory<PerfectFitContext> contextFactory,
            ITokenGenerator tokenGenerator,
            ITokenValidator tokenValidator,
            IPasswordHasher<Account> passwordHasher)
            : base(contextFactory)
        {
            this.tokenGenerator = tokenGenerator;
            this.tokenValidator = tokenValidator;
            this.passwordHasher = passwordHasher;
        }

        #region Authentication Routes
        [HttpGet("verify")]
        public async Task<IActionResult> VerifyAsync(CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();
            var exists = await context.Accounts.AnyAsync(e => e.ID == AccountID, cancellationToken);

            return exists ? Ok() : Unauthorized();
        }

        [HttpPost("register")]
        [AllowAnonymous]
        public async Task<IActionResult> RegisterAsync([FromBody]RegisterAccountModel model, CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            var isEmailAddressRegistered = await context.Accounts
                .IsEmailAddressRegisteredAsync(model.EmailAddress, cancellationToken);

            if (isEmailAddressRegistered)
                return BadRequest(new ErrorResponse("E-Mail Address is already Registered!"));

            Account account = (model.EmailAddress, model.Password, (model.FullName, model.Gender, model.BirthDate));
            account.Password = passwordHasher.HashPassword(account, model.Password.Trim());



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
                .GetByEmailAddressAsync(model.EmailAddress, cancellationToken);

            if (account == null || passwordHasher.VerifyHashedPassword(account, account.Password, model.Password.Trim()) == PasswordVerificationResult.Failed)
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
                .GetAsync(AccountID, cancellationToken);

            return Ok(AccountResponse.FromAccount(account));
        }

        [HttpPut]
        public async Task<IActionResult> UpdatePasswordAsync([FromBody] UpdatePasswordModel model, CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .GetAsync(AccountID, cancellationToken);

            if (passwordHasher.VerifyHashedPassword(account, account.Password, model.OldPassword.Trim()) == PasswordVerificationResult.Failed)
                return BadRequest(new ErrorResponse("Current Password does not match with the Password entered!"));

            account.Password = passwordHasher.HashPassword(account, model.NewPassword.Trim());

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
        public async Task<IActionResult> GetActivities(DateTime? date, CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .Include(e => e.Activities.Where(e => date == null || e.DateRecorded.Date == date.Value.Date).AsQueryable())
                .ThenInclude(e => (e as MealActivity).Meal)
                .ThenInclude(e => e.Servings)
                .ThenInclude(e => e.Food)
                .Include(e => e.Activities.Where(e => date == null || e.DateRecorded.Date == date.Value.Date).AsQueryable())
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
