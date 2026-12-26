using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;
using PerfectFit.Domain.Entities.Accounts;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.Persistence.Configurations
{
    internal sealed class AccountEntityTypeConfiguration : IEntityTypeConfiguration<Account>
    {
        public void Configure(EntityTypeBuilder<Account> builder)
        {
            builder.ToTable("Accounts");

            builder.HasKey(e => e.ID);
            builder.Property(e => e.ID)
                .HasColumnName("AccountID");

            builder.Property(e => e.EmailAddress)
                .HasColumnName("EmailAddress")
                .IsRequired()
                .HasMaxLength(256)
                .HasField("emailAddress");

            builder.HasIndex(e => e.EmailAddress)
                .IsUnique();

            builder.Property(e => e.Password)
                .HasColumnName("Password")
                .IsRequired()
                .HasMaxLength(256)
                .HasField("password");

            builder.OwnsOne(e => e.PersonalInformation, pi =>
            {
                pi.Property(e => e.FullName)
                .HasColumnName("FullName")
                .IsRequired()
                .HasMaxLength(256);

                pi.Property(e => e.Gender)
                .HasColumnName("Gender")
                .IsRequired()
                .HasMaxLength(1)
                .IsUnicode(false)
                .IsFixedLength();

                pi.Property(e => e.BirthDate)
                .HasColumnName("BirthDate")
                .HasColumnType("date")
                .IsRequired();
            });

            builder.Navigation(e => e.PersonalInformation)
                .HasField("personalInformation")
                .IsRequired();

            builder.OwnsMany(e => e.Anthropometries, a =>
            {
                a.ToTable("Anthropometries");

                a.WithOwner()
                .HasForeignKey("AccountID");

                a.Property<int>("AnthropometryID");
                a.HasKey("AnthropometryID");

                a.Property(e => e.Height)
                .HasColumnName("Height")
                .HasColumnType("float")
                .IsRequired();

                a.Property(e => e.Weight)
                .HasColumnName("Weight")
                .HasColumnType("float")
                .IsRequired();

                a.Property(e => e.DateRecorded)
                .HasColumnName("DateRecorded")
                .HasColumnType("datetime")
                .IsRequired();
            });

            builder.Navigation(e => e.Anthropometries)
                .AutoInclude(false)
                .HasField("anthropometries");

            builder.OwnsMany(e => e.RefreshTokens, rt =>
            {
                rt.ToTable("RefreshTokens");

                rt.WithOwner()
                .HasForeignKey("AccountID");

                rt.Property<int>("RefreshTokenID");
                rt.HasKey("RefreshTokenID");

                rt.Property(e => e.Value)
                .HasColumnName("Value")
                .IsRequired();
            });

            builder.Navigation(e => e.RefreshTokens)
                .AutoInclude(false)
                .HasField("refreshTokens");

            builder.HasOne(e => e.SelectedMealPlan)
                .WithMany()
                .OnDelete(DeleteBehavior.SetNull);

            builder.HasOne(e => e.SelectedCoach)
                .WithMany()
                .OnDelete(DeleteBehavior.SetNull);

            builder.HasMany(e => e.Activities)
                .WithOne()
                .HasForeignKey("AccountID")
                .OnDelete(DeleteBehavior.Cascade)
                .IsRequired();
        }
    }
}
