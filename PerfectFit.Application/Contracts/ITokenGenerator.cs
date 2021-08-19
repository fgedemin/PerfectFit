using System;

namespace PerfectFit.Application.Contracts
{
    public interface ITokenGenerator
    {
        string GenerateAccessToken(Guid accountID);
        string GenerateRefreshToken();
    }
}
