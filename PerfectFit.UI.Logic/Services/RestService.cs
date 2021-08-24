using PerfectFit.UI.Logic.Contracts.Services;
using PerfectFit.UI.Logic.Exceptions;
using PerfectFit.UI.Logic.Models;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Text;
using System.Text.Json;
using System.Threading;
using System.Threading.Tasks;

namespace PerfectFit.UI.Logic.Services
{
    public class RestService
        : IAuthService
        , IAccountService
    {
        private const string MEDIA_TYPE = "application/json";
        private readonly HttpClient httpClient;
        private readonly TokenService tokenService;

        public RestService(HttpClient httpClient, TokenService tokenService)
        {
            this.httpClient = httpClient;
            this.tokenService = tokenService;
        }

        public async Task LoginAsync(LoginAccount login, CancellationToken cancellationToken = default)
        {
            try
            {
                var httpRequest = new HttpRequestMessage(HttpMethod.Post, "account/login")
                {
                    Content = new StringContent(
                    JsonSerializer.Serialize(login),
                    Encoding.UTF8,
                    MEDIA_TYPE)
                };

                using (var result = await httpClient.SendAsync(httpRequest, HttpCompletionOption.ResponseHeadersRead, cancellationToken))
                {
                    using (var stream = await result.Content.ReadAsStreamAsync())
                    {

                    }
                }
                    
            }
            catch(Exception ex)
            {

            }
        }

        public async Task LogoutAsync(string accessToken, CancellationToken cancellationToken = default)
        {
            await Task.CompletedTask;
        }

        public async Task RefreshAsync(string refreshToken, CancellationToken cancellationToken = default)
        {
            await Task.CompletedTask;
        }

        public async Task RegisterAsync(RegisterAccount register, CancellationToken cancellationToken = default)
        {
            var httpRequest = new HttpRequestMessage(HttpMethod.Post, "account/register")
            {
                Content = new StringContent(
                    JsonSerializer.Serialize(register),
                    Encoding.UTF8,
                    MEDIA_TYPE)
            };

            using (var response = await httpClient.SendAsync(httpRequest, HttpCompletionOption.ResponseHeadersRead, cancellationToken))
            {
                if (!response.IsSuccessStatusCode)
                {
                    if (response.StatusCode == HttpStatusCode.BadRequest)
                    {
                        throw new Exception();
                    }
                }

                var stream = await response.Content.ReadAsStreamAsync();
                var result = await JsonSerializer.DeserializeAsync(stream, typeof(object));
            } 
        }

        public Task GetAccountAsync(CancellationToken cancellationToken = default)
        {
            throw new NotImplementedException();
        }

        public Task UpdatePasswordAsync(UpdatePassword updatePassword, CancellationToken cancellationToken = default)
        {
            throw new NotImplementedException();
        }

        public Task UpdatePersonalInformationAsync(UpdatePersonalInformation updatePersonalInformation, CancellationToken cancellationToken = default)
        {
            throw new NotImplementedException();
        }
    }
}
