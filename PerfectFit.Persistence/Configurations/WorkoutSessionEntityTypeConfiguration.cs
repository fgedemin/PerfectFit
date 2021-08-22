using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;
using PerfectFit.Domain.Entities.Workouts;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.Persistence.Configurations
{

    internal sealed class WorkoutSessionEntityTypeConfiguration : IEntityTypeConfiguration<WorkoutSession>
    {
        public void Configure(EntityTypeBuilder<WorkoutSession> builder)
        {
            builder.ToTable("WorkoutSessions");

            builder.HasKey(e => e.ID);
            builder.Property(e => e.ID)
                .HasColumnName("WorkoutSessionID");

            builder.Ignore(e => e.CaloriesBurned);

            builder.OwnsMany(e => e.Details, d =>
            {
                d.WithOwner()
                .HasForeignKey("WorkoutSessionID");

                d.Property<int>("WorkoutSessionDetailsID");
                d.HasKey("WorkoutSessionDetailsID");

                d.Property(e => e.Duration)
                .HasColumnName("Duration")
                .IsRequired();

                d.HasOne(e => e.WorkoutRoutine)
                .WithMany()
                .OnDelete(DeleteBehavior.Cascade)
                .IsRequired();
            });
        }
    }
}
