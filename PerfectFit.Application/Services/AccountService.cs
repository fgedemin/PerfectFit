using Microsoft.EntityFrameworkCore;
using PerfectFit.Application.Models.Requests.Accounts;
using PerfectFit.Application.Models.Responses;
using PerfectFit.Persistence;
using System;
using System.Threading;
using System.Threading.Tasks;

using static PerfectFit.Application.Constants.ResponseConstants;

namespace PerfectFit.Application.Services
{
    public class AccountService
    {
        private readonly IDbContextFactory<PerfectFitContext> contextFactory;

        public AccountService(IDbContextFactory<PerfectFitContext> contextFactory)
        {
            this.contextFactory = contextFactory;
        }

        public async Task<Response> UpdatePasswordAsync(Guid accountID, UpdatePasswordRequest request, CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts.FirstOrDefaultAsync(
                e => e.ID == accountID,
                cancellationToken);

            if (account == null)
                return Response.NotFound(ACCOUNT_NOT_FOUND_ERROR_MESSAGE);

            if (!account.IsPasswordMatch(request.OldPassword))
                return Response.BadRequest(ACCOUNT_PASSWORD_NOT_EQUAL_ERROR_MESSAGE);

            if (request.NewPassword.Trim() != request.ConfirmPassword.Trim())
                return Response.BadRequest(ACCOUNT_PASSWORDS_NOT_MATCH_ERROR_MESSAGE);

            account.Password = request.NewPassword;

            await context.SaveChangesAsync(cancellationToken);

            return Response.Success();
        }

        public async Task<Response> UpdatePersonalInformationAsync(Guid accountID, UpdatePersonalInformationRequest request, CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts.FirstOrDefaultAsync(
                e => e.ID == accountID,
                cancellationToken);

            if (account == null)
                return Response.NotFound(ACCOUNT_NOT_FOUND_ERROR_MESSAGE);

            account.PersonalInformation = (request.FullName, request.Gender, request.BirthDate);

            await context.SaveChangesAsync(cancellationToken);

            return Response.Success();
        }

        public async Task<Response> AddAnthropometryRecord(Guid accountID, AddAnthropometryRequest request, CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            var account = await context.Accounts.FirstOrDefaultAsync(e => e.ID == accountID, cancellationToken);

            if (account == null)
                return Response.NotFound(ACCOUNT_NOT_FOUND_ERROR_MESSAGE);

            account.AddAnthropometry(request.Height, request.Weight);

            await context.SaveChangesAsync(cancellationToken);

            return Response.Success();
        }
    }
}
