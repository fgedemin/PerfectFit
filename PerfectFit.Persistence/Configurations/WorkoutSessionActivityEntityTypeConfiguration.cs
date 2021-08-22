using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;
using PerfectFit.Domain.Entities.Activities;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.Persistence.Configurations
{

    internal sealed class WorkoutSessionActivityEntityTypeConfiguration : IEntityTypeConfiguration<WorkoutSessionActivity>
    {
        public void Configure(EntityTypeBuilder<WorkoutSessionActivity> builder)
        {
            builder.HasOne(e => e.WorkoutSession)
                .WithMany()
                .OnDelete(DeleteBehavior.Cascade)
                .IsRequired();
        }
    }
}
