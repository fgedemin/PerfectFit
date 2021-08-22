using Microsoft.Extensions.DependencyInjection;
using PerfectFit.UI.Application.Behaviors;
using PerfectFit.UI.Application.Contracts.Services;
using PerfectFit.UI.Application.Services;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.UI.Application
{
    public static class DependencyInjection
    {
        public static IServiceCollection AddApplicationLayer(this IServiceCollection services)
        {
            services.AddHttpClient<RestService>(cfg =>
            {
                cfg.BaseAddress = new("http://localhost:44074");
                cfg.DefaultRequestHeaders.Clear();
                cfg.DefaultRequestHeaders.Accept.Add(new("application/json"));
            })
            .AddHttpMessageHandler<AuthenticationDelegatingHandler>()
            .AddHttpMessageHandler<TimeoutDelegatingHandler>()
            .AddHttpMessageHandler<RetryPolicyDelegatingHandler>();

            services.AddSingleton<AuthTokenService>();
            services.AddScoped<IAccountAuthenticationService>(e => e.GetRequiredService<RestService>());
            services.AddScoped<IAccountService>(e => e.GetRequiredService<RestService>());

            return services;
        }
    }
}
