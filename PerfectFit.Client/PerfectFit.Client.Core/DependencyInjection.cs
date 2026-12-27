using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.Options;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Caching;
using PerfectFit.Client.Core.Http;
using PerfectFit.Client.Core.Http.Accounts;
using PerfectFit.Client.Core.Http.Auth;
using PerfectFit.Client.Core.Http.Coaches;
using PerfectFit.Client.Core.Http.MealPlans;
using PerfectFit.Client.Core.Http.Workouts;
using System.Net.Http.Headers;

namespace PerfectFit.Client.Core;

public static class DependencyInjection
{
    public static IServiceCollection AddPerfectFitClientApplication(this IServiceCollection services,IConfiguration configuration)
    {
        services.Configure<ApiOptions>(configuration.GetSection(ApiOptions.SectionName));
        services.AddSingleton<ISessionCache, InMemorySessionCache>();
        services.AddTransient<JwtAuthHandler>();

        AddApiClient<IAuthHttpClient, AuthHttpClient>(services);
        AddApiClient<IAccountHttpClient, AccountHttpClient>(services);
        AddApiClient<IMealPlanHttpClient, MealPlanHttpClient>(services);
        AddApiClient<ICoachHttpClient, CoachHttpClient>(services);
        AddApiClient<IWorkoutHttpClient, WorkoutHttpClient>(services);

        services.AddMediator(options =>
        {
            options.Namespace = "PerfectFit.Client.Core";
            options.ServiceLifetime = ServiceLifetime.Transient;
        });

        return services;
    }

    private static void AddApiClient<TInterface, TImplementation>(IServiceCollection services)
        where TInterface : class
        where TImplementation : class, TInterface
    {
        services
            .AddHttpClient<TInterface, TImplementation>((sp, client) =>
            {
                var options = sp.GetRequiredService<IOptions<ApiOptions>>().Value;

                if (string.IsNullOrWhiteSpace(options.BaseUrl))
                {
                    throw new InvalidOperationException("ApiOptions:BaseUrl is not configured in appsettings.json.");
                }

                var baseUrl = options.BaseUrl.TrimEnd('/') + "/";

                client.BaseAddress = new Uri(baseUrl, UriKind.Absolute);
                client.DefaultRequestHeaders.Accept.Clear();
                client.DefaultRequestHeaders.Accept.Add(new MediaTypeWithQualityHeaderValue("application/json"));
            })
            .AddHttpMessageHandler<JwtAuthHandler>();
    }
}
