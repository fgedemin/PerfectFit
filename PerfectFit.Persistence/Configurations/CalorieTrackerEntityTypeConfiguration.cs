using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;
using PerfectFit.Domain.Entities.Accounts;
using PerfectFit.Domain.Entities.CalorieTrackers;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.Persistence.Configurations
{
    internal sealed class CalorieTrackerEntityTypeConfiguration : IEntityTypeConfiguration<CalorieTracker>
    {
        public void Configure(EntityTypeBuilder<CalorieTracker> builder)
        {
            builder.ToTable("CalorieTrackers");

            builder.HasKey(e => e.ID);
            builder.Property(e => e.ID)
                .HasColumnName("CalorieTrackerID");

            builder.Property<Guid>("AccountID");

            builder.HasOne<Account>()
                .WithMany(e => e.CalorieTrackers)
                .HasForeignKey("AccountID")
                .IsRequired()
                .OnDelete(DeleteBehavior.Cascade);

            builder.Property(e => e.DateRecorded)
                .HasColumnName("DateRecorded")
                .HasColumnType("datetime")
                .IsRequired();

            builder.HasDiscriminator<string>("CalorieTrackerType")
                .HasValue<MealCalorieTracker>("meal");
        }
    }
}
