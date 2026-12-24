using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;
using PerfectFit.Domain.Entities.Workouts;
using PerfectFit.Domain.Entities.Workouts.Enums;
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
            builder.HasOne(e => e.Workout)
                .WithMany()
                .OnDelete(DeleteBehavior.Cascade)
                .IsRequired();
        }
    }
}
