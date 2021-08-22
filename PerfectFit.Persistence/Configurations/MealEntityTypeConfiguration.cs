using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;
using PerfectFit.Domain.Entities.MealPlans;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.Persistence.Configurations
{
    internal sealed class MealEntityTypeConfiguration : IEntityTypeConfiguration<Meal>
    {
        public void Configure(EntityTypeBuilder<Meal> builder)
        {
            builder.ToTable("Meals");

            builder.HasKey(e => e.ID);
            builder.Property(e => e.ID)
                .HasColumnName("MealID");

            builder.HasIndex("MealPlanID", "MealType", "DayOfWeek")
                .IsUnique(true);

            builder.Property(e => e.MealType)
                .HasColumnName("MealType")
                .IsRequired()
                .HasConversion<int>();

            builder.Property(e => e.DayOfWeek)
                .HasColumnName("DayOfWeek")
                .IsRequired()
                .HasConversion<int>();

            builder.OwnsMany(e => e.Servings, s =>
            {
                s.ToTable("Servings");

                s.WithOwner()
                .HasForeignKey("MealID");

                s.Property<int>("ServingID");
                s.HasKey("ServingID");

                s.HasOne(e => e.Food)
                .WithMany()
                .IsRequired(false)
                .OnDelete(DeleteBehavior.SetNull);

                s.Property(e => e.Factor)
                .HasColumnName("Factor")
                .IsRequired();
            });

            builder.Ignore(e => e.TotalCalories);
        }
    }
}
