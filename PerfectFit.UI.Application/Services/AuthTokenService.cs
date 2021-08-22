using PerfectFit.UI.Application.Models;

namespace PerfectFit.UI.Application.Services
{
    public class AuthTokenService
    {
        public AccountToken AccountToken { get; set; }

        public AuthTokenService()
        {
            AccountToken = null;
        }
    }
}
