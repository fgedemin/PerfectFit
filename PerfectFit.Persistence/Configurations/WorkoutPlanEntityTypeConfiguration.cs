using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;
using PerfectFit.Domain.Entities.Workouts;

namespace PerfectFit.Persistence.Configurations
{

    internal sealed class WorkoutPlanEntityTypeConfiguration : IEntityTypeConfiguration<WorkoutPlan>
    {
        public void Configure(EntityTypeBuilder<WorkoutPlan> builder)
        {
            builder.ToTable("WorkoutPlans");

            builder.HasKey(e => e.ID);
            builder.Property(e => e.ID)
                .HasColumnName("WorkoutPlanID");

            builder.HasMany(e => e.WorkoutRoutines)
                .WithOne()
                .HasForeignKey("WorkoutPlanID")
                .OnDelete(DeleteBehavior.Cascade)
                .IsRequired();
        }
    }
}
