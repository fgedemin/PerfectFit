using PerfectFit.UI.Application.Services;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Net.Http;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace PerfectFit.UI.Application.Behaviors
{
    public class AuthenticationDelegatingHandler : DelegatingHandler
    {
        private readonly AuthTokenService tokenService;

        public AuthenticationDelegatingHandler(AuthTokenService tokenService)
        {
            this.tokenService = tokenService;
        }

        protected override async Task<HttpResponseMessage> SendAsync(HttpRequestMessage request, CancellationToken cancellationToken)
        {
            var token = tokenService.AccountToken.Access;

            request.Headers.Authorization = new System.Net.Http.Headers.AuthenticationHeaderValue("Bearer", token);

            return await base.SendAsync(request, cancellationToken);
        }
    }
}
