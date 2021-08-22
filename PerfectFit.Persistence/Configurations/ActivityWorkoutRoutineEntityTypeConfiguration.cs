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
    internal sealed class ActivityWorkoutRoutineEntityTypeConfiguration : IEntityTypeConfiguration<ActivityWorkoutRoutine>
    {
        public void Configure(EntityTypeBuilder<ActivityWorkoutRoutine> builder)
        {
            builder.Property<Guid>("WorkoutID");

            builder.HasOne(e => e.Workout)
                .WithMany()
                .OnDelete(DeleteBehavior.Cascade)
                .IsRequired();

            builder.HasDiscriminator<string>("activity_type")
                .HasValue<ActivityWorkoutRoutine>("warmup")
                .HasValue<ActivityWorkoutRoutine>("main");
        }
    }
}
