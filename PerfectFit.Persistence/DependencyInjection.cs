using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;

namespace PerfectFit.Persistence
{
    public static class DependencyInjection
    {
        public static IServiceCollection AddPersistenceLayer(this IServiceCollection services, IConfiguration configuration)
        {
            var connectionString = configuration["ConnectionStrings:pf"];
            //var connectionString = configuration["ConnectionStrings:PerfectFit"];

            services.AddDbContextFactory<PerfectFitContext>(
                optionsAction: o => o.UseSqlServer(connectionString),
                lifetime: ServiceLifetime.Singleton);

            return services;
        }
    }
}
