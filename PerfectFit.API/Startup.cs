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
using Microsoft.OpenApi.Models;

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
            services.AddPersistenceLayer(Configuration);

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
            services.AddSwaggerGen(cfg =>
            {
                var jwtAuthScheme = new OpenApiSecurityScheme
                {
                    Scheme = "Bearer",
                    BearerFormat = "JWT",
                    Name = "Authorization",
                    In = ParameterLocation.Header,
                    Type = SecuritySchemeType.ApiKey,
                    Description = "JWT Authorization Header using Bearer Token Scheme (Example: 'Bearer [ACCESS_TOKEN]'",

                    Reference = new OpenApiReference
                    {
                        Id = JwtBearerDefaults.AuthenticationScheme,
                        Type = ReferenceType.SecurityScheme
                    }
                };

                cfg.SwaggerDoc("v1", new() { Title = "PerfectFit.API", Version = "v1" });
                cfg.AddSecurityDefinition(jwtAuthScheme.Reference.Id, jwtAuthScheme);
                cfg.AddSecurityRequirement(new() { { jwtAuthScheme, Array.Empty<string>() } });
            });

            services.AddCors(o => o.AddPolicy("MyPolicy", b => 
            {
                b.AllowAnyMethod();
                b.AllowAnyHeader();
                b.AllowAnyOrigin();
            }));
        }

        // This method gets called by the runtime. Use this method to configure the HTTP request pipeline.
        public void Configure(IApplicationBuilder app, IWebHostEnvironment env)
        {
            if (env.IsDevelopment())
            {
                app.UseSwagger();
                app.UseSwaggerUI(c =>
                {
                    c.SwaggerEndpoint("/swagger/v1/swagger.json", "PerfectFit API v1");
                });

                app.UseDeveloperExceptionPage();
            }

            app.UseCors("MyPolicy");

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
