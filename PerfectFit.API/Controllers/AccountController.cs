using Microsoft.AspNetCore.Authentication;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using PerfectFit.API.Contracts;
using PerfectFit.API.Extensions;
using PerfectFit.API.Models;
using PerfectFit.API.Models.Criterias;
using PerfectFit.API.Models.Requests.Account;
using PerfectFit.API.Services;
using PerfectFit.Domain.Entities.Accounts;
using PerfectFit.Domain.Entities.CalorieTrackers;
using PerfectFit.Domain.Entities.MealPlans.Enums;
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
    public class AccountController : ControllerBase
    {
        private readonly ITokenValidator tokenValidator;
        private readonly ITokenGenerator tokenGenerator;
        private readonly IDbContextFactory<PerfectFitContext> contextFactory;

        public AccountController(
            ITokenValidator tokenValidator,
            ITokenGenerator tokenGenerator,
            IDbContextFactory<PerfectFitContext> contextFactory)
        {
            this.tokenValidator = tokenValidator;
            this.tokenGenerator = tokenGenerator;
            this.contextFactory = contextFactory;
        }

        #region Authentication Routes
        [HttpPost("auth")]
        [AllowAnonymous]
        public async Task<IActionResult> RegisterAsync([FromBody]RegisterAccountRequest request, CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            var emailAddressAlreadyTaken = await context.Accounts
                .ContainsExistingEmailAddressAsync(request.EmailAddress, cancellationToken);

            if (emailAddressAlreadyTaken)
                return BadRequest(new ErrorResponse("E-Mail Address is already taken!"));

            var account = (request.EmailAddress, request.Password, (request.FullName, request.Gender, request.BirthDate));

            context.Accounts.Add(account);

            await context.SaveChangesAsync(cancellationToken);

            return Ok();
        }

        [HttpGet("auth")]
        [AllowAnonymous]
        public async Task<IActionResult> LoginAsync([FromBody]LoginAccountRequest request, CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .GetByEmailAddressAsync(request.EmailAddress, cancellationToken);

            if (account == null)
                return BadRequest(new ErrorResponse("E-Mail Address is not yet taken. Would you like to Signup?"));

            if (!account.IsPasswordMatch(request.Password))
                return BadRequest(new ErrorResponse("Invalid Password!"));

            string accessToken = tokenGenerator.GenerateAccessToken(account.ID);
            string refreshToken = tokenGenerator.GenerateRefreshToken();

            account.AddRefreshToken(new(refreshToken));

            await context.SaveChangesAsync(cancellationToken);

            return Ok(new { accessToken, refreshToken });
        }

        [HttpPut("auth")]
        [AllowAnonymous]
        public async Task<IActionResult> RefreshTokenAsync(string token, CancellationToken cancellationToken = default)
        {
            if (!tokenValidator.IsRefreshTokenValid(token))
                return BadRequest(new ErrorResponse("Refresh Token is invalid!"));

            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .IncludeRefreshTokens()
                .GetByRefreshTokenAsync(token, cancellationToken);

            if (account == null)
                return BadRequest(new ErrorResponse("Refresh Token is invalid!"));

            account.RemoveRefreshToken(token);

            string accessToken = tokenGenerator.GenerateAccessToken(account.ID);
            string refreshToken = tokenGenerator.GenerateRefreshToken();

            account.AddRefreshToken(refreshToken);

            await context.SaveChangesAsync(cancellationToken);

            return Ok(new { accessToken, refreshToken });
        }

        [HttpDelete("auth")]
        public async Task<IActionResult> LogoutAsync(CancellationToken cancellationToken = default)
        {
            var accountID = GetAccountIDFromToken();

            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .IncludeRefreshTokens()
                .GetAsync(accountID, cancellationToken);

            account.ClearRefreshTokens();

            await context.SaveChangesAsync(cancellationToken);

            return Ok();
        }
        #endregion

        #region Accounts
        [HttpGet]
        public async Task<IActionResult> GetAccountAsync(CancellationToken cancellationToken = default)
        {
            var accountID = GetAccountIDFromToken();

            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .IncludeAnthropometries()
                .IncludeSelectedMealPlan(MealPlanCriteria.IncludeRatings | MealPlanCriteria.IncludeMeals | MealPlanCriteria.IncludeMealContent)
                .IncludeSelectedCoach()
                .GetAsync(accountID, cancellationToken);

            return Ok(account);
        }

        [HttpPut]
        public async Task<IActionResult> UpdatePasswordAsync([FromBody] UpdatePasswordRequest request, CancellationToken cancellationToken = default)
        {
            var accountID = GetAccountIDFromToken();

            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .GetAsync(accountID, cancellationToken);

            if (!account.IsPasswordMatch(request.OldPassword))
                return BadRequest(new ErrorResponse("Current Password does not match with the Password entered!"));

            account.Password = request.NewPassword;

            await context.SaveChangesAsync(cancellationToken);

            return Ok();
        }
        #endregion

        #region Personal Information
        [HttpPut("personalinfo")]
        public async Task<IActionResult> UpdatePersonalInformationAsync([FromBody]UpdatePersonalInformationRequest request, CancellationToken cancellationToken = default)
        {
            var accountID = GetAccountIDFromToken();

            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .GetAsync(accountID, cancellationToken);

            account.PersonalInformation = (request.FullName, request.Gender, request.BirthDate);

            await context.SaveChangesAsync(cancellationToken);

            return Ok();
        }
        #endregion

        #region Anthropometry
        [HttpGet("anthropometry")]
        [Obsolete("Use GetAccountAsync Route instead.")]
        public async Task<IActionResult> GetAllAnthropometriesAsync(CancellationToken cancellationToken = default)
        {
            var accountID = GetAccountIDFromToken();

            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .IncludeAnthropometries()
                .GetAsync(accountID, cancellationToken);

            var anthropometries = account.Anthropometries;

            return Ok(anthropometries);
        }

        [HttpPost("anthropometry")]
        public async Task<IActionResult> AddAnthropometryRecordAsync([FromBody]AddAnthropometryRequest request, CancellationToken cancellationToken = default)
        {
            var accountID = GetAccountIDFromToken();

            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .GetAsync(accountID, cancellationToken);

            account.AddAnthropometry(request.Height, request.Weight);

            await context.SaveChangesAsync(cancellationToken);

            return Ok();
        }

        [HttpDelete("anthropometry")]
        public async Task<IActionResult> ClearAllAnthropometriesAsync(CancellationToken cancellationToken = default)
        {
            var accountID = GetAccountIDFromToken();

            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .IncludeAnthropometries()
                .GetAsync(accountID, cancellationToken);

            account.ClearAnthropometries();

            await context.SaveChangesAsync(cancellationToken);

            return Ok();
        }
        #endregion

        #region Calorie Trackers
        [HttpGet("calories")]
        [Obsolete("Use GetAccountAsync route instead.")]
        public async Task<IActionResult> GetCalorieTrackers(CancellationToken cancellationToken = default)
        {
            var accountID = GetAccountIDFromToken();

            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts
                .IncludeCalorieTrackers()
                .IncludeSelectedMealPlan(MealPlanCriteria.IncludeMealContent | MealPlanCriteria.IncludeMeals)
                .GetAsync(accountID, cancellationToken);

            var calorieTrackers = account.CalorieTrackers;

            return Ok(calorieTrackers);
        }
        #endregion

        private Guid GetAccountIDFromToken()
        {
            return new Guid(HttpContext.User.FindFirstValue("AccountID"));
        }
    }
}
