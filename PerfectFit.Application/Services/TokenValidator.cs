using Microsoft.IdentityModel.Tokens;
using PerfectFit.Application.Contracts;
using PerfectFit.Application.Models;
using System;
using System.IdentityModel.Tokens.Jwt;
using System.Text;

namespace PerfectFit.Application.Services
{
    public class TokenValidator : ITokenValidator
    {
        private readonly JwtSettings settings;

        public TokenValidator(JwtSettings settings)
        {
            this.settings = settings;
        }


        public bool IsAccessTokenValid(string token)
        {
            return ValidateToken(token, settings.AccessToken);
        }

        public bool IsRefreshTokenValid(string token)
        {
            return ValidateToken(token, settings.RefreshToken);
        }

        private bool ValidateToken(string token, string issuerToken)
        {
            const int clockSkewInMinutes = 5;

            var tokenHandler = new JwtSecurityTokenHandler();
            var validationParameters = new TokenValidationParameters
            {
                ValidateIssuerSigningKey = true,
                IssuerSigningKey = new SymmetricSecurityKey(
                    Encoding.UTF8.GetBytes(issuerToken)),

                ValidateIssuer = true,
                ValidIssuer = settings.Issuer,

                ValidateAudience = true,
                ValidAudience = settings.Audience,

                ValidateLifetime = true,
                ClockSkew = TimeSpan.FromMinutes(clockSkewInMinutes)
            };

            try
            {
                tokenHandler.ValidateToken(token, validationParameters, out _);
                return true;
            }
            catch
            {
                return false;
            }
        }
    }
}
