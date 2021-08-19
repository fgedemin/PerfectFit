using Ardalis.GuardClauses;
using PerfectFit.Domain.Common;
using System;
using System.Collections.Generic;

namespace PerfectFit.Domain.Entities.Shared
{
    public class Anthropometry : Value<Anthropometry>
    {
        public float Height { get; }
        public float Weight { get; }
        public DateTime DateRecorded { get; }

        private Anthropometry() { } // EF Core


        internal Anthropometry(float height, float weight)
        {
            Height = Guard.Against.NegativeOrZero(height, nameof(Height));
            Weight = Guard.Against.NegativeOrZero(weight, nameof(Weight));
            DateRecorded = DateTime.Now;
        }

        protected override IEnumerable<object> GetEqualityComponents()
        {
            yield return Height;
            yield return Weight;
        }

        public static implicit operator Anthropometry((float height, float weight) anthropometry)
            => new(anthropometry.height, anthropometry.weight);
    }
}
