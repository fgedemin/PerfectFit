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
    internal sealed class MealActivityEntityTypeConfiguration : IEntityTypeConfiguration<MealActivity>
    {
        public void Configure(EntityTypeBuilder<MealActivity> builder)
        {
            builder.HasOne(e => e.Meal)
                .WithMany()
                .OnDelete(DeleteBehavior.Cascade)
                .IsRequired();
        }
    }
}
