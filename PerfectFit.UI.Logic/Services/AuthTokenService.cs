using PerfectFit.UI.Logic.Contracts.Services;
using PerfectFit.UI.Logic.Models;

namespace PerfectFit.UI.Logic.Services
{
    public class TokenService : ITokenService
    {
        internal AccountToken AccountToken { get; set; }

        public TokenService()
        {
            AccountToken = null;
        }

        public void SetToken(object obj)
        {
            if (obj is AccountToken token)
            {
                AccountToken = token;
            }    
        }
    }
}
