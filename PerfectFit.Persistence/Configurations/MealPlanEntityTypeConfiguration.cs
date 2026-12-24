using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;
using PerfectFit.Domain.Entities.Coaches;
using PerfectFit.Domain.Entities.MealPlans;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.Persistence.Configurations
{
    internal sealed class MealPlanEntityTypeConfiguration : IEntityTypeConfiguration<MealPlan>
    {
        public void Configure(EntityTypeBuilder<MealPlan> builder)
        {
            builder.ToTable("MealPlans");

            builder.HasKey(e => e.ID);
            builder.Property(e => e.ID)
                .HasColumnName("MealPlanID");

            builder.Property(e => e.Name)
                .HasColumnName("Name")
                .IsRequired()
                .HasMaxLength(128);

            builder.Property(e => e.Description)
                .HasColumnName("Description")
                .IsRequired(false);

            builder.Property(e => e.ImageURL)
                .HasColumnName("ImageURL")
                .IsRequired(false)
                .HasMaxLength(2048);

            builder.HasMany(e => e.Meals)
                .WithOne()
                .OnDelete(DeleteBehavior.Cascade)
                .IsRequired();

            builder.HasMany(e => e.Ratings)
                .WithOne()
                .IsRequired()
                .OnDelete(DeleteBehavior.Cascade);

            builder.Ignore(e => e.TotalRatings);
        }
    }
}
