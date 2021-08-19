using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;
using PerfectFit.Domain.Entities.Accounts;
using PerfectFit.Domain.Entities.Ratings;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.Persistence.Configurations
{
    internal sealed class RatingEntityTypeConfiguration : IEntityTypeConfiguration<Rating>
    {
        public void Configure(EntityTypeBuilder<Rating> builder)
        {
            builder.ToTable("Ratings");

            builder.HasKey(e => e.ID);
            builder.Property(e => e.ID)
                .HasColumnName("RatingID");

            builder.HasOne<Account>()
                .WithMany()
                .HasForeignKey(e => e.AccountID)
                .IsRequired()
                .OnDelete(DeleteBehavior.Cascade);

            builder.Property(e => e.Value)
                .HasColumnName("Value")
                .IsRequired();

            builder.HasDiscriminator<string>("RatingType")
                .HasValue<MealPlanRating>("mealplan")
                .HasValue<CoachRating>("coach");
        }
    }
}
