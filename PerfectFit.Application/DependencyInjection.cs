using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;
using PerfectFit.Application.Contracts;
using PerfectFit.Application.Models;
using PerfectFit.Application.Services;

namespace PerfectFit.Application
{
    public static class DependencyInjection
    {
        public static IServiceCollection AddApplicationLayer(this IServiceCollection services, IConfiguration configuration, out JwtSettings jwtSettings)
        {
            jwtSettings = GetJwtSettings(configuration);

            services.AddSingleton(jwtSettings);
            services.AddSingleton<ITokenGenerator, TokenGenerator>();
            services.AddSingleton<ITokenValidator, TokenValidator>();
            services.AddSingleton<IAuthenticationService, AuthenticationService>();

            return services;
        }

        private static JwtSettings GetJwtSettings(IConfiguration configuration)
        {
            var jwtSettings = new JwtSettings
            {
                AccessToken = configuration["JwtSettings:accessToken"],
                RefreshToken = configuration["JwtSettings:refreshToken"],
                Issuer = configuration["JwtSettings:issuer"],
                Audience = configuration["JwtSettings:audience"],
                AccessTokenExpirationInMinutes = int.Parse(configuration["JwtSettings:accessTokenExpirationInMinutes"]),
                RefreshTokenExpirationInMinutes = int.Parse(configuration["JwtSettings:refreshTokenExpirationInMinutes"])
            };

            return jwtSettings;
        }
    }
}
