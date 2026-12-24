using Microsoft.Extensions.DependencyInjection;
using PerfectFit.UI.Contracts.Services;
using PerfectFit.UI.Services;
using PerfectFit.UI.ViewModels;
using PerfectFit.UI.ViewModels.CoachVM;
using PerfectFit.UI.ViewModels.DashboardVM;
using PerfectFit.UI.ViewModels.MealPlanVM;
using PerfectFit.UI.ViewModels.WorkoutPlanVM;
using PerfectFit.UI.Views;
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
            var services = new ServiceCollection()
                .AddSingleton<IAuthService, RestService>()
                .AddSingleton<IAccountService, RestService>()
                .AddSingleton<IMealPlanService, RestService>()
                .AddSingleton<ICoachService, RestService>()
                .AddSingleton<IWorkoutService, RestService>()
                .AddSingleton<INavigationService, NavigationService>()
                .AddSingleton<IDialogService, DialogService>()

                .AddSingleton<LoadingPage>()

                .AddTransient<AppShell>()

                .AddTransient<LoginViewModel>()
                .AddTransient<RegisterViewModel>()

                .AddScoped<DashboardViewModel>()
                .AddScoped<MealPlanViewModel>()
                .AddScoped<WorkoutPlanViewModel>()
                .AddScoped<CoachViewModel>()
                .AddTransient<AccountViewModel>()

                .AddScoped<PersonalInformationViewModel>()
                .AddScoped<EditPersonalInformationViewModel>()
                .AddScoped<AnthropometryViewModel>()
                .AddScoped<RecordBmiViewModel>()
                .AddScoped<AnthropometriesViewModel>()
                .AddScoped<ActivityViewModel>()

                .AddTransient<ChangePasswordViewModel>()

                .AddScoped<MealPlanDetailsViewModel>()
                .AddScoped<MealPlanMiniViewModel>()
                .AddScoped<MealsTodayViewModel>()
                .AddScoped<MealDetailsViewModel>()
                .AddScoped<SelectedMealPlanDetailsViewModel>()
                .AddScoped<RateMealPlanViewModel>()
                .AddScoped<MealPlanDetailsControlViewModel>()

                .AddScoped<SelectedCoachMiniViewModel>()
                .AddScoped<CoachDetailsControlViewModel>()
                .AddScoped<CoachDetailsViewModel>()
                .AddScoped<SelectedCoachDetailsViewModel>()
                .AddScoped<RateCoachViewModel>()
                .AddScoped<CoachPreferredMealPlanViewModel>()
                .AddScoped<CoachPreferredWorkoutPlanViewModel>()

                .AddScoped<WorkoutPlanDetailsControlViewModel>()
                .AddScoped<WorkoutSessionViewModel>();

            return services;
        }
    }
}
