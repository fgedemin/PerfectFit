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
    internal sealed class WorkoutEntityTypeConfiguration : IEntityTypeConfiguration<Workout>
    {
        public void Configure(EntityTypeBuilder<Workout> builder)
        {
            builder.ToTable("Workouts");

            builder.HasKey(e => e.ID);
            builder.Property(e => e.ID)
                .HasColumnName("WorkoutID");

            builder.Property(e => e.Name)
                .HasColumnName("Name")
                .IsRequired()
                .HasMaxLength(64);

            builder.Property(e => e.GifURL)
                .HasColumnName("GifURL")
                .IsRequired(false)
                .HasMaxLength(2048);

            builder.HasIndex(e => e.Name)
                .IsUnique();
        }
    }
}
