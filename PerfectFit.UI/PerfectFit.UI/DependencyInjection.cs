using Microsoft.Extensions.DependencyInjection;
using PerfectFit.UI.Contracts.Services;
using PerfectFit.UI.Services;
using PerfectFit.UI.ViewModels;
using PerfectFit.UI.Views;

namespace PerfectFit.UI
{
    public static class DependencyInjection
    {
        public static IServiceCollection AddUI(this IServiceCollection services)
        {
            return services
                .AddSingleton<IDialogService, DialogService>()
                .AddSingleton<INavigationService, NavigationService>()

                .AddTransient<AppShell>()
                .AddTransient<LoginPage>()
                .AddTransient<RegisterPage>()
                .AddTransient<DashboardPage>()
                .AddTransient<MealPlanPage>()

                .AddTransient<LoginViewModel>()
                .AddTransient<RegisterViewModel>()
                .AddTransient<DashboardViewModel>()
                .AddTransient<MealPlanViewModel>();
        }
    }
}
