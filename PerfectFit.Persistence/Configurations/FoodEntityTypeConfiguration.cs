using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;
using PerfectFit.Domain.Entities.Foods;

namespace PerfectFit.Persistence.Configurations
{
    internal sealed class FoodEntityTypeConfiguration : IEntityTypeConfiguration<Food>
    {
        public void Configure(EntityTypeBuilder<Food> builder)
        {
            builder.ToTable("Foods");

            builder.HasKey(e => e.ID);
            builder.Property(e => e.ID)
                .HasColumnName("FoodID");

            builder.Property(e => e.Name)
                .HasColumnName("Name")
                .IsRequired()
                .HasMaxLength(128);

            builder.OwnsOne(e => e.Nutrient, n =>
            {
                n.Property(e => e.Carbohydrates)
                .HasColumnName("Carbohydrates")
                .HasColumnType("float")
                .IsRequired();

                n.Property(e => e.Proteins)
                .HasColumnName("Proteins")
                .HasColumnType("float")
                .IsRequired();

                n.Property(e => e.Fats)
                .HasColumnName("Fats")
                .HasColumnType("float")
                .IsRequired();

                n.Ignore(e => e.Calories);
            });

            builder.Navigation(e => e.Nutrient)
                .IsRequired();
        }
    }
}
