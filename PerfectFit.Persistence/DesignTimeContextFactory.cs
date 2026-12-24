using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Design;
using Microsoft.Extensions.Configuration;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.Persistence
{
    internal sealed class DesignTimeContextFactory : IDesignTimeDbContextFactory<PerfectFitContext>
    {
        public PerfectFitContext CreateDbContext(string[] args)
        {
            string path = Directory.GetCurrentDirectory();

            var config = new ConfigurationBuilder()
                .SetBasePath(path)
                .AddJsonFile("appsettings.json")
                .Build();

            //string connectionString = config.GetConnectionString("pf");
            string connectionString = config.GetConnectionString("PerfectFit");

            if (string.IsNullOrWhiteSpace(connectionString))
                throw new InvalidOperationException("connection string does not exist!");

            var options = new DbContextOptionsBuilder<PerfectFitContext>()
                .UseSqlServer(connectionString)
                .Options;

            return new PerfectFitContext(options);
        }
    }
}
