using System;

namespace PerfectFit.API.Contracts
{
    public interface ITokenGenerator
    {
        string GenerateAccessToken(Guid accountID);
        string GenerateRefreshToken();
    }
}
