using PerfectFit.Domain.Common;
using PerfectFit.Domain.Entities.MealPlans.Enums;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.Domain.Entities.MealPlans
{
    public class Meal : Entity
    {
        public MealType MealType { get; private set; }
        public DayOfWeek DayOfWeek { get; private set; }
        public IReadOnlyCollection<Serving> Servings { get; private set; }
        public double TotalCalories
            => Servings.DefaultIfEmpty(Serving.Empty).Average(e => e.Food.Nutrient.Calories * e.Factor);

        private Meal() { } // EF Core
    }
}
