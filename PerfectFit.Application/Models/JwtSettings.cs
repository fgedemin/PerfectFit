namespace PerfectFit.Application.Models
{
    public class JwtSettings
    {
        public string AccessToken { get; set; }
        public string RefreshToken { get; set; }
        public string Issuer { get; set; }
        public string Audience { get; set; }
        public int AccessTokenExpirationInMinutes { get; set; }
        public int RefreshTokenExpirationInMinutes { get; set; }
    }
}
