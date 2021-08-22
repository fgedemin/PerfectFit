using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;
using PerfectFit.Domain.Entities.Workouts;
using System;

namespace PerfectFit.Persistence.Configurations
{

    internal sealed class MainWorkoutRoutineEntityTypeConfiguration : IEntityTypeConfiguration<MainWorkoutRoutine>
    {
        public void Configure(EntityTypeBuilder<MainWorkoutRoutine> builder)
        {
            builder.Property<Guid>("WorkoutID");

            builder.Property(e => e.CaloriesBurned)
                .HasColumnName("CaloriesBurned")
                .HasColumnType("float")
                .IsRequired();

            builder.Property(e => e.Sets)
                .HasColumnName("Sets")
                .IsRequired();
        }
    }
}
