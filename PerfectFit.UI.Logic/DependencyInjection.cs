using Microsoft.Extensions.DependencyInjection;
using PerfectFit.UI.Logic.Contracts.Services;
using PerfectFit.UI.Logic.Services;
using System;
using System.Collections.Generic;
using System.Net.Http.Headers;
using System.Text;

namespace PerfectFit.UI.Logic
{
    public static class DependencyInjection
    {
        public static IServiceCollection AddLogic(this IServiceCollection services)
        {
            services.AddHttpClient<RestService>(cfg =>
            {
                cfg.BaseAddress = new Uri("https://perfectfit-api-is2.conveyor.cloud");
                cfg.DefaultRequestHeaders.Clear();
                cfg.DefaultRequestHeaders.Accept.Add(new MediaTypeWithQualityHeaderValue("application/json"));
            });
            //.AddHttpMessageHandler<AuthenticationDelegatingHandler>()
            //.AddHttpMessageHandler<TimeoutDelegatingHandler>()
            //.AddHttpMessageHandler<RetryPolicyDelegatingHandler>();

            services.AddSingleton<TokenService>();
            services.AddScoped<IAuthService>(e => e.GetRequiredService<RestService>());
            services.AddScoped<IAccountService>(e => e.GetRequiredService<RestService>());
            return services;
        }
    }
}
