using Ardalis.GuardClauses;
using PerfectFit.Domain.Common;
using System.Collections.Generic;

namespace PerfectFit.Domain.Entities.Foods
{
    public class Nutrient : Value<Nutrient>
    {
        public float Carbohydrates { get; }
        public float Proteins { get; }
        public float Fats { get; }
        public float Calories => (4 * (Carbohydrates + Proteins)) + (9 * Fats);

        public Nutrient(float carbohydrates, float proteins, float fats)
        {
            Carbohydrates = Guard.Against.Negative(carbohydrates, nameof(Carbohydrates));
            Proteins = Guard.Against.Negative(proteins, nameof(Proteins));
            Fats = Guard.Against.Negative(fats, nameof(Fats));
        }

        protected override IEnumerable<object> GetEqualityComponents()
        {
            yield return Carbohydrates;
            yield return Proteins;
            yield return Fats;
        }
    }
}
