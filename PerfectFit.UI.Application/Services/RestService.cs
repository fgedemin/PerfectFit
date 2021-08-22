using PerfectFit.UI.Application.Contracts.Services;
using PerfectFit.UI.Application.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Net.Http;
using System.Text;
using System.Text.Json;
using System.Threading;
using System.Threading.Tasks;

namespace PerfectFit.UI.Application.Services
{
    public class RestService
        : IAccountAuthenticationService
        , IAccountService
    {
        private const string MEDIA_TYPE = "application/json";
        private readonly HttpClient httpClient;
        private readonly AuthTokenService tokenService;

        public RestService(HttpClient httpClient, AuthTokenService tokenService)
        {
            this.httpClient = httpClient;
            this.tokenService = tokenService;
        }

        public async Task<AccountToken> LoginAsync(LoginAccountModel model, CancellationToken cancellationToken = default)
        {
            var httpRequest = CreateAuthenticationRequest(HttpMethod.Get, model);

            var result = await httpClient.SendAsync(httpRequest, cancellationToken);

            return null;
        }

        public async Task LogoutAsync(string accessToken, CancellationToken cancellationToken = default)
        {
            await Task.CompletedTask;
        }

        public async Task<AccountToken> RefreshAsync(string refreshToken, CancellationToken cancellationToken = default)
        {
            await Task.CompletedTask;
            return null;
        }

        public async Task RegisterAsync(RegisterAccountModel model, CancellationToken cancellationToken = default)
        {
            var httpRequest = CreateAuthenticationRequest(HttpMethod.Get, model);

            var result = await httpClient.SendAsync(httpRequest, cancellationToken);
        }

        private static HttpRequestMessage CreateAuthenticationRequest<TRequest>(HttpMethod httpMethod, TRequest request)
            where TRequest : class
        {
            var httpRequestMessage = new HttpRequestMessage(httpMethod, "account/auth")
            {
                Content = new StringContent(
                    JsonSerializer.Serialize(request),
                    Encoding.UTF8,
                    MEDIA_TYPE)
            };

            return httpRequestMessage;
        }

        public Task GetAccountAsync(CancellationToken cancellationToken = default)
        {
            throw new NotImplementedException();
        }

        public Task UpdatePasswordAsync(UpdatePasswordModel model, CancellationToken cancellationToken = default)
        {
            throw new NotImplementedException();
        }

        public Task UpdatePersonalInformationAsync(UpdatePersonalInformationModel model, CancellationToken cancellationToken = default)
        {
            throw new NotImplementedException();
        }
    }
}
