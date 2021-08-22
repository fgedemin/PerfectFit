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

    internal sealed class WorkoutRoutineOnPlanEntityTypeConfiguration : IEntityTypeConfiguration<WorkoutRoutineOnPlan>
    {
        public void Configure(EntityTypeBuilder<WorkoutRoutineOnPlan> builder)
        {
            builder.ToTable("WorkoutRoutineOnPlans");

            builder.Property<Guid>("WorkoutPlanID");
            builder.Property<Guid>("WorkoutRoutineID");

            builder.HasKey("WorkoutPlanID", "WorkoutRoutineID");

            builder.HasOne(e => e.WorkoutRoutine)
                .WithMany()
                .HasForeignKey("WorkoutRoutineID")
                .OnDelete(DeleteBehavior.Cascade);
        }
    }
}
