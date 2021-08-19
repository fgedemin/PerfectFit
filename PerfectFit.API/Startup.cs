using Microsoft.AspNetCore.Builder;
using Microsoft.AspNetCore.Hosting;
using Microsoft.AspNetCore.HttpsPolicy;
using Microsoft.AspNetCore.Mvc;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.Hosting;
using Microsoft.Extensions.Logging;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;

using PerfectFit.Persistence;
using Microsoft.IdentityModel.Tokens;
using System.Text;
using PerfectFit.API.Models;
using PerfectFit.API.Contracts;
using PerfectFit.API.Services;
using Microsoft.AspNetCore.Authentication.JwtBearer;
using System.Text.Json.Serialization;

namespace PerfectFit.API
{
    public class Startup
    {
        public Startup(IConfiguration configuration)
        {
            Configuration = configuration;
        }

        public IConfiguration Configuration { get; }

        // This method gets called by the runtime. Use this method to add services to the container.
        public void ConfigureServices(IServiceCollection services)
        {
            var jwtSettings = GetJwtSettings(Configuration);

            services.AddSingleton(jwtSettings);
            services.AddSingleton<ITokenValidator, TokenValidator>();
            services.AddSingleton<ITokenGenerator, TokenGenerator>();
            services.AddPersistenceLayer(Configuration["ConnectionStrings:pf"]);

            services.AddAuthentication(options =>
            {
                options.DefaultAuthenticateScheme = JwtBearerDefaults.AuthenticationScheme;
                options.DefaultChallengeScheme = JwtBearerDefaults.AuthenticationScheme;
            }).AddJwtBearer(JwtBearerDefaults.AuthenticationScheme, options =>
            {
                options.TokenValidationParameters = new()
                {
                    ValidateIssuerSigningKey = true,
                    IssuerSigningKey = new SymmetricSecurityKey(
                        Encoding.UTF8.GetBytes(jwtSettings.AccessToken)),

                    ValidateIssuer = true,
                    ValidIssuer = jwtSettings.Issuer,

                    ValidateAudience = true,
                    ValidAudience = jwtSettings.Audience,

                    ValidateLifetime = true,
                    ClockSkew = TimeSpan.FromMinutes(5)
                };
            });

            services.AddControllers();
                //.AddJsonOptions(options =>
                //{
                //    options.JsonSerializerOptions.ReferenceHandler = ReferenceHandler.Preserve;
                //});
        }

        // This method gets called by the runtime. Use this method to configure the HTTP request pipeline.
        public void Configure(IApplicationBuilder app, IWebHostEnvironment env)
        {
            if (env.IsDevelopment())
            {
                app.UseDeveloperExceptionPage();
            }

            app.UseHttpsRedirection();

            app.UseRouting();

            app.UseAuthentication();
            app.UseAuthorization();

            app.UseEndpoints(endpoints =>
            {
                endpoints.MapControllers();
            });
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
