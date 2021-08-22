using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;
using PerfectFit.Domain.Entities.Workouts;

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

            builder.HasDiscriminator<string>("workout_routine_type")
                .HasValue<RestWorkoutRoutine>("rest")
                .HasValue<ActivityWorkoutRoutine>("activity");
        }
    }
}
