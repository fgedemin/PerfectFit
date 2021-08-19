using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;
using PerfectFit.Domain.Entities.CalorieTrackers;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.Persistence.Configurations
{
    internal sealed class MealCalorieTrackerEntityTypeConfiguration : IEntityTypeConfiguration<MealCalorieTracker>
    {
        public void Configure(EntityTypeBuilder<MealCalorieTracker> builder)
        {
            builder.HasOne(e => e.Meal)
                .WithMany()
                .OnDelete(DeleteBehavior.Cascade)
                .IsRequired();
        }
    }
}
