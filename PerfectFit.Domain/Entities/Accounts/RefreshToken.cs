using PerfectFit.Domain.Common;
using System.Collections.Generic;

namespace PerfectFit.Domain.Entities.Accounts
{
    public class RefreshToken : Value<RefreshToken>
    {
        public string Value { get; }

        private RefreshToken() { } // EF Core
        internal RefreshToken(string refreshToken)
        {
            Value = refreshToken;
        }

        protected override IEnumerable<object> GetEqualityComponents()
        {
            yield return Value;
        }

        public static implicit operator RefreshToken(string token)
            => new(token);
    }
}
