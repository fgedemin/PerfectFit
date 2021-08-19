using Microsoft.IdentityModel.Tokens;
using PerfectFit.Application.Contracts;
using PerfectFit.Application.Models;
using System;
using System.Collections.Generic;
using System.IdentityModel.Tokens.Jwt;
using System.Security.Claims;
using System.Text;

namespace PerfectFit.Application.Services
{
    public class TokenGenerator : ITokenGenerator
    {
        private readonly JwtSettings settings;

        public TokenGenerator(JwtSettings settings)
        {
            this.settings = settings;
        }

        public string GenerateAccessToken(Guid accountID)
        {
            List<Claim> claims = new();

            claims.Add(new(JwtRegisteredClaimNames.Jti, Guid.NewGuid().ToString()));
            claims.Add(new("AccountID", accountID.ToString()));

            return BuildToken(settings.AccessToken, settings.Issuer, settings.Audience, settings.AccessTokenExpirationInMinutes, claims);
        }

        public string GenerateRefreshToken()
        {
            return BuildToken(settings.RefreshToken, settings.Issuer, settings.Audience, settings.RefreshTokenExpirationInMinutes);
        }

        private static string BuildToken(
            string secretKey,
            string issuer,
            string audience,
            int tokenExpirationInMinutes,
            List<Claim> claims = null)
        {
            var key = new SymmetricSecurityKey(
                Encoding.UTF8.GetBytes(secretKey));

            var token = new JwtSecurityToken(
                issuer: issuer,
                audience: audience,
                claims: claims,
                notBefore: DateTime.UtcNow,
                expires: DateTime.UtcNow.AddMinutes(tokenExpirationInMinutes),
                signingCredentials: new(key, SecurityAlgorithms.HmacSha256));

            return new JwtSecurityTokenHandler().WriteToken(token);
        }
    }
}
