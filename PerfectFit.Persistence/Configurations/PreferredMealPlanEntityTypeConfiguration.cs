using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;
using PerfectFit.Domain.Entities.Coaches;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.Persistence.Configurations
{
    internal sealed class PreferredMealPlanEntityTypeConfiguration : IEntityTypeConfiguration<PreferredMealPlan>
    {
        public void Configure(EntityTypeBuilder<PreferredMealPlan> builder)
        {
            builder.ToTable("CoachPreferredMealPlans");

            builder.Property(e => e.CoachID)
                .HasColumnName("CoachID");

            builder.Property<Guid>("MealPlanID");

            builder.HasKey("CoachID", "MealPlanID");

            builder.HasOne(e => e.MealPlan)
                .WithMany()
                .HasForeignKey("MealPlanID")
                .OnDelete(DeleteBehavior.Cascade);
        }
    }
}
