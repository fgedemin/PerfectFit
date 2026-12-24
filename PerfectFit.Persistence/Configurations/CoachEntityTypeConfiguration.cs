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
    internal sealed class CoachEntityTypeConfiguration : IEntityTypeConfiguration<Coach>
    {
        public void Configure(EntityTypeBuilder<Coach> builder)
        {
            builder.ToTable("Coaches");

            builder.HasKey(e => e.ID);
            builder.Property(e => e.ID)
                .HasColumnName("CoachID");

            builder.Property(e => e.ImageURL)
                .HasColumnName("ImageURL")
                .IsRequired(false)
                .HasMaxLength(2048);

            builder.OwnsOne(e => e.PersonalInformation, pi =>
            {
                pi.Property(e => e.FullName)
                .HasColumnName("FullName")
                .IsRequired()
                .HasMaxLength(256);

                pi.Property(e => e.Gender)
                .HasColumnName("Gender")
                .IsRequired()
                .HasMaxLength(1)
                .IsUnicode(false)
                .IsFixedLength();

                pi.Property(e => e.BirthDate)
                .HasColumnName("BirthDate")
                .HasColumnType("date")
                .IsRequired();
            });

            builder.Navigation(e => e.PersonalInformation)
                .IsRequired();

            builder.OwnsOne(e => e.Anthropometry, a =>
            {
                a.Property(e => e.Height)
                .HasColumnName("Height")
                .HasColumnType("float")
                .IsRequired();

                a.Property(e => e.Weight)
                .HasColumnName("Weight")
                .HasColumnType("float")
                .IsRequired();

                a.Property(e => e.DateRecorded)
                .HasColumnName("DateRecorded")
                .HasColumnType("datetime")
                .IsRequired();
            });

            builder.Navigation(e => e.Anthropometry)
                .IsRequired();

            builder.HasMany(e => e.PreferredMealPlans)
                .WithOne()
                .HasForeignKey(e => e.CoachID)
                .OnDelete(DeleteBehavior.Cascade)
                .IsRequired();

            builder.HasMany(e => e.PreferredWorkoutPlans)
                .WithOne()
                .HasForeignKey(e => e.CoachID)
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
