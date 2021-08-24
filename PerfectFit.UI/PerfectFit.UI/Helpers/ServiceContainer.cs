using Microsoft.Extensions.DependencyInjection;
using PerfectFit.UI.Logic;
using System;

namespace PerfectFit.UI.Helpers
{
    public class ServiceContainer
    {
        private static readonly object sync = new object();
        private static IServiceProvider instance;

        public static IServiceProvider Instance
        {
            get
            {
                if (instance == null)
                {
                    lock (sync)
                    {
                        if (instance == null)
                        {
                            instance = ConfigureServices().BuildServiceProvider();
                        }
                    }
                }

                return instance;
            }
        }

        private static IServiceCollection ConfigureServices()
        {
            var services = new ServiceCollection();

            services.AddLogic();
            services.AddUI();

            return services;
        }
    }
}
