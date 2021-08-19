namespace PerfectFit.Application.Contracts
{
    public interface ITokenValidator
    {
        bool IsAccessTokenValid(string token);
        bool IsRefreshTokenValid(string token);
    }
}
