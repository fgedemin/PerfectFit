using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;
using PerfectFit.Domain.Entities.Workouts;
using PerfectFit.Domain.Entities.Workouts.Enums;

namespace PerfectFit.Persistence.Configurations
{
    internal sealed class WorkoutRoutineEntityTypeConfiguration : IEntityTypeConfiguration<WorkoutRoutine>
    {
        public void Configure(EntityTypeBuilder<WorkoutRoutine> builder)
        {
            builder.ToTable("WorkoutRoutines");

            builder.HasKey(e => e.ID);
            builder.Property(e => e.ID)
                .HasColumnName("WorkoutRoutineID");

            builder.Property(e => e.Duration)
                .HasColumnName("Duration")
                .IsRequired();

            builder.Property(e => e.RoutineType)
                .IsRequired()
                .HasConversion<int>();

            builder.HasDiscriminator(e => e.RoutineType)
                .HasValue<RestWorkoutRoutine>(RoutineType.Rest)
                .HasValue<WarmupWorkoutRoutine>(RoutineType.Warmup)
                .HasValue<MainWorkoutRoutine>(RoutineType.Main);
        }
    }
}
