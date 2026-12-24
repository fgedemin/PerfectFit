using Microsoft.EntityFrameworkCore;
using PerfectFit.Domain.Entities.Accounts;
using PerfectFit.Domain.Entities.Coaches;
using PerfectFit.Domain.Entities.Foods;
using PerfectFit.Domain.Entities.MealPlans;
using PerfectFit.Domain.Entities.Workouts;
using System.Reflection;

namespace PerfectFit.Persistence
{
    public sealed class PerfectFitContext : DbContext
    {
        public DbSet<Account> Accounts { get; set; }
        public DbSet<Coach> Coaches { get; set; }
        public DbSet<Food> Foods { get; set; }
        public DbSet<MealPlan> MealPlans { get; set; }
        public DbSet<WorkoutPlan> WorkoutPlans { get; set; }
        public DbSet<WorkoutRoutine> WorkoutRoutines { get; set; }

        public PerfectFitContext(DbContextOptions<PerfectFitContext> options) : base(options) { }

        protected override void OnModelCreating(ModelBuilder builder)
        {
            builder.UseCollation("SQL_Latin1_General_CP1_CI_AS");
            builder.ApplyConfigurationsFromAssembly(Assembly.GetExecutingAssembly());
        }
    }
}
