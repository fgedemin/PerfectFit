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


    public class PreferredWorkoutPlanEntityTypeConfiguration : IEntityTypeConfiguration<PreferredWorkoutPlan>
    {
        public void Configure(EntityTypeBuilder<PreferredWorkoutPlan> builder)
        {
            builder.ToTable("CoachPreferredWorkoutPlans");

            builder.Property(e => e.CoachID)
                .HasColumnName("CoachID");

            builder.Property<Guid>("WorkoutPlanID");

            builder.HasKey("CoachID", "WorkoutPlanID");

            builder.HasOne(e => e.WorkoutPlan)
                .WithMany()
                .HasForeignKey("WorkoutPlanID")
                .OnDelete(DeleteBehavior.Cascade);
        }
    }
}
