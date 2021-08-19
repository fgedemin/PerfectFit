using Microsoft.EntityFrameworkCore;
using PerfectFit.Application.Contracts;
using PerfectFit.Application.Models.Requests.Authentication;
using PerfectFit.Application.Models.Responses;
using PerfectFit.Persistence;
using System;
using System.Linq;
using System.Threading;
using System.Threading.Tasks;

using static PerfectFit.Application.Constants.ResponseConstants;

namespace PerfectFit.Application.Services
{
    public class AuthenticationService : IAuthenticationService
    {
        private readonly IDbContextFactory<PerfectFitContext> contextFactory;
        private readonly ITokenGenerator tokenGenerator;
        private readonly ITokenValidator tokenValidator;

        public AuthenticationService(
            ITokenGenerator tokenGenerator,
            ITokenValidator tokenValidator,
            IDbContextFactory<PerfectFitContext> contextFactory)
        {
            this.tokenGenerator = tokenGenerator;
            this.tokenValidator = tokenValidator;
            this.contextFactory = contextFactory;
        }

        public async Task<Response> RegisterAccountAsync(RegisterAccountRequest request, CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            if (await context.Accounts.AnyAsync(e => e.EmailAddress == request.EmailAddress, cancellationToken))
                return Response.BadRequest(ACCOUNT_EMAIL_ALREADY_EXIST_ERROR_MESSAGE);

            var account = (request.EmailAddress, request.Password, (request.FullName, request.Gender, request.BirthDate));

            context.Accounts.Add(account);

            await context.SaveChangesAsync(cancellationToken);

            return Response.Success();
        }

        public async Task<Response> LoginAccountAsync(LoginAccountRequest request, CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts.FirstOrDefaultAsync(
                e => e.EmailAddress == request.EmailAddress,
                cancellationToken);

            if (account == null)
                return Response.NotFound(ACCOUNT_NOT_FOUND_ERROR_MESSAGE);

            if (account.IsPasswordMatch(request.Password))
                return Response.BadRequest(ACCOUNT_PASSWORD_NOT_EQUAL_ERROR_MESSAGE);

            string accessToken = tokenGenerator.GenerateAccessToken(account.ID);
            string refreshToken = tokenGenerator.GenerateRefreshToken();

            account.AddRefreshToken(new(refreshToken));

            await context.SaveChangesAsync(cancellationToken);

            return Response.Success(new { accessToken, refreshToken });
        }

        public async Task<Response> RefreshTokenAsync(string rawRefreshToken, CancellationToken cancellationToken = default)
        {
            if (!tokenValidator.IsRefreshTokenValid(rawRefreshToken))
                return Response.BadRequest(REFRESH_TOKEN_INVALID_ERROR_MESSAGE);

            using var context = contextFactory.CreateDbContext();
            var refreshToken = new Guid(rawRefreshToken);

            var account = await context.Accounts.FirstOrDefaultAsync(
                e => e.RefreshTokens.Any(t => t.Value == refreshToken),
                cancellationToken);

            if (account == null)
                return Response.BadRequest(REFRESH_TOKEN_INVALID_ERROR_MESSAGE);

            account.RemoveRefreshToken(refreshToken);

            string accessToken = tokenGenerator.GenerateAccessToken(account.ID);
            string newRefreshToken = tokenGenerator.GenerateRefreshToken();

            account.AddRefreshToken(new(newRefreshToken));

            await context.SaveChangesAsync(cancellationToken);

            return Response.Success(new { accessToken, refreshToken });
        }

        public async Task<Response> LogoutAccountAsync(Guid accountID, CancellationToken cancellationToken)
        {
            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts.FirstOrDefaultAsync(
                e => e.ID == accountID,
                cancellationToken);

            if (account == null)
                return Response.NotFound(ACCOUNT_NOT_FOUND_ERROR_MESSAGE);

            account.ClearRefreshTokens();

            await context.SaveChangesAsync(cancellationToken);

            return Response.Success();
        }
    }
}
