using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;
using PerfectFit.Domain.Entities.Accounts;
using PerfectFit.Domain.Entities.Activities;
using PerfectFit.Domain.Entities.Activities.Enums;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.Persistence.Configurations
{
    internal sealed class ActivityEntityTypeConfiguration : IEntityTypeConfiguration<Activity>
    {
        public void Configure(EntityTypeBuilder<Activity> builder)
        {
            builder.ToTable("Activities");

            builder.HasKey(e => e.ID);
            builder.Property(e => e.ID)
                .HasColumnName("ActivityID");

            builder.Property<Guid>("AccountID");

            builder.HasOne<Account>()
                .WithMany(e => e.Activities)
                .HasForeignKey("AccountID")
                .IsRequired()
                .OnDelete(DeleteBehavior.Cascade);

            builder.Property(e => e.DateRecorded)
                .HasColumnName("DateRecorded")
                .HasColumnType("datetime")
                .IsRequired();

            builder.Property(e => e.ActivityType)
                .IsRequired()
                .HasConversion<int>();

            builder.HasDiscriminator(e => e.ActivityType)
                .HasValue<MealActivity>(ActivityType.Meal)
                .HasValue<WorkoutSessionActivity>(ActivityType.Workout);
        }
    }
}
