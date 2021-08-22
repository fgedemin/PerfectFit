using PerfectFit.Domain.Common;

namespace PerfectFit.Domain.Entities.Foods
{
    public class Food : Entity
    {
        public string Name { get; private set; }
        public Nutrient Nutrient { get; private set; }

        private Food() { } // EF Core

        public static Food Empty
            => new() { Nutrient = new(0, 0, 0) };
    }
}
