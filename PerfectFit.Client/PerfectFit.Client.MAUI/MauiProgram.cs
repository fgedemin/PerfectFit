using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.Logging;
using PerfectFit.Client.Core;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.ViewModels.Account;
using PerfectFit.Client.Core.ViewModels.Auth;
using PerfectFit.Client.Core.ViewModels.Coaches;
using PerfectFit.Client.Core.ViewModels.Dashboard;
using PerfectFit.Client.Core.ViewModels.MealPlans;
using PerfectFit.Client.Core.ViewModels.Workouts;
using PerfectFit.Client.MAUI.Services;
using PerfectFit.Client.MAUI.Views;
using PerfectFit.Client.MAUI.Views.DashboardV;

namespace PerfectFit.Client.MAUI;

public static class MauiProgram
{
    public static MauiApp CreateMauiApp()
    {
        var builder = MauiApp.CreateBuilder();
        builder
            .UseMauiApp<App>()
            .ConfigureFonts(fonts =>
            {
                fonts.AddFont("OpenSans-Regular.ttf", "OpenSansRegular");
                fonts.AddFont("OpenSans-Semibold.ttf", "OpenSansSemibold");
            });

        var configuration = LoadConfiguration();
        builder.Services.Configure<TokenStorageOptions>(configuration.GetSection(TokenStorageOptions.SectionName));
        builder.Services.AddPerfectFitClientCore(configuration);

        builder.Services.AddSingleton<IThemePaletteProvider, PlatformThemePaletteProvider>();
        builder.Services.AddSingleton<IToastManager, ToastManager>();
        builder.Services.AddSingleton<INotifier, MauiNotifier>();
        builder.Services.AddSingleton<OverlayLoadingService>();
        builder.Services.AddSingleton<ILoadingService>(sp => sp.GetRequiredService<OverlayLoadingService>());
        builder.Services.AddSingleton<ITokenStore, PlatformTokenStore>();

        var registry = new PageRegistry()
            .Register<LoginViewModel, LoginPage>()
            .Register<RegisterViewModel, RegisterPage>()
            .Register<AccountViewModel, AccountPage>()
            .Register<ChangePasswordViewModel, ChangePasswordPage>()
            .Register<DashboardViewModel, DashboardPage>()
            .Register<EditPersonalInformationViewModel, EditPersonalInformationPage>()
            .Register<RecordBmiViewModel, RecordBmiPage>()
            .Register<AnthropometriesViewModel, BmiPage>()
            .Register<ActivityViewModel, ActivityPage>()
            .Register<ActivityViewModel, ActivityPage>()
            .Register<MealPlanViewModel, MealPlanPage>()
            .Register<MealPlanDetailsViewModel, MealPlanDetailsPage>()
            .Register<SelectedMealPlanDetailsViewModel, SelectedMealPlanDetailsPage>()
            .Register<MealsTodayViewModel, MealsTodayPage>()
            .Register<MealDetailsViewModel, MealDetailsPage>()
            .Register<RateMealPlanViewModel, RateMealPlanPage>()
            .Register<RateMealPlanViewModel, RateMealPlanPage>()
            .Register<WorkoutPlanViewModel, WorkoutPlanPage>()
            .Register<WorkoutPlanDetailsViewModel, WorkoutPlanDetailsPage>()
            .Register<WorkoutSessionViewModel, WorkoutSessionPage>()
            .Register<WorkoutSessionViewModel, WorkoutSessionPage>()
            .Register<CoachViewModel, CoachPage>()
            .Register<CoachDetailsViewModel, CoachDetailsPage>()
            .Register<SelectedCoachDetailsViewModel, SelectedCoachDetailsPage>()
            .Register<RateCoachViewModel, RateCoachPage>()
            .Register<CoachPreferredMealPlanViewModel, CoachPreferredMealPlanPage>()
            .Register<CoachPreferredMealPlanDetailsViewModel, CoachPreferredMealPlanDetailsPage>()
            .Register<CoachPreferredWorkoutPlanViewModel, CoachPreferredWorkoutPlanPage>()
            .Register<CoachPreferredWorkoutPlanDetailsViewModel, CoachPreferredWorkoutPlanDetailsPage>();

        builder.Services.AddSingleton(registry);
        builder.Services.AddSingleton<INavigationService, ShellNavigationService>();
        builder.Services.AddSingleton<AppShell>();
        builder.Services.AddSingleton<App>();

        // ViewModels & Pages (Auth + Account slice)
        builder.Services.AddTransient<LoginViewModel>();
        builder.Services.AddTransient<RegisterViewModel>();
        builder.Services.AddTransient<AccountViewModel>();
        builder.Services.AddTransient<ChangePasswordViewModel>();
        builder.Services.AddTransient<EditPersonalInformationViewModel>();
        builder.Services.AddTransient<PersonalInformationViewModel>();
        builder.Services.AddTransient<RecordBmiViewModel>();
        builder.Services.AddTransient<AnthropometriesViewModel>();
        builder.Services.AddTransient<AnthropometryViewModel>();
        builder.Services.AddTransient<ActivityViewModel>();
        builder.Services.AddTransient<DashboardViewModel>();
        builder.Services.AddTransient<MealPlanViewModel>();
        builder.Services.AddTransient<MealPlanMiniViewModel>();
        builder.Services.AddTransient<MealPlanDetailsViewModel>();
        builder.Services.AddTransient<MealPlanDetailsControlViewModel>();
        builder.Services.AddTransient<SelectedMealPlanDetailsViewModel>();
        builder.Services.AddTransient<MealsTodayViewModel>();
        builder.Services.AddTransient<MealDetailsViewModel>();
        builder.Services.AddTransient<RateMealPlanViewModel>();
        builder.Services.AddTransient<WorkoutPlanViewModel>();
        builder.Services.AddTransient<WorkoutPlanDetailsViewModel>();
        builder.Services.AddTransient<WorkoutPlanDetailsControlViewModel>();
        builder.Services.AddTransient<WorkoutSessionViewModel>();
        builder.Services.AddTransient<CoachViewModel>();
        builder.Services.AddTransient<SelectedCoachMiniViewModel>();
        builder.Services.AddTransient<CoachDetailsViewModel>();
        builder.Services.AddTransient<CoachDetailsControlViewModel>();
        builder.Services.AddTransient<SelectedCoachDetailsViewModel>();
        builder.Services.AddTransient<RateCoachViewModel>();
        builder.Services.AddTransient<CoachPreferredMealPlanViewModel>();
        builder.Services.AddTransient<CoachPreferredMealPlanDetailsViewModel>();
        builder.Services.AddTransient<CoachPreferredWorkoutPlanViewModel>();
        builder.Services.AddTransient<CoachPreferredWorkoutPlanDetailsViewModel>();

        builder.Services.AddTransient<LoginPage>();
        builder.Services.AddTransient<RegisterPage>();
        builder.Services.AddTransient<AccountPage>();
        builder.Services.AddTransient<ChangePasswordPage>();
        builder.Services.AddTransient<DashboardPage>();
        builder.Services.AddTransient<EditPersonalInformationPage>();
        builder.Services.AddTransient<RecordBmiPage>();
        builder.Services.AddTransient<BmiPage>();
        builder.Services.AddTransient<ActivityPage>();
        builder.Services.AddTransient<MealPlanPage>();
        builder.Services.AddTransient<MealPlanDetailsPage>();
        builder.Services.AddTransient<SelectedMealPlanDetailsPage>();
        builder.Services.AddTransient<MealsTodayPage>();
        builder.Services.AddTransient<MealDetailsPage>();
        builder.Services.AddTransient<RateMealPlanPage>();
        builder.Services.AddTransient<WorkoutPlanPage>();
        builder.Services.AddTransient<WorkoutPlanDetailsPage>();
        builder.Services.AddTransient<WorkoutSessionPage>();
        builder.Services.AddTransient<CoachPage>();
        builder.Services.AddTransient<CoachDetailsPage>();
        builder.Services.AddTransient<SelectedCoachDetailsPage>();
        builder.Services.AddTransient<RateCoachPage>();
        builder.Services.AddTransient<CoachPreferredMealPlanPage>();
        builder.Services.AddTransient<CoachPreferredMealPlanDetailsPage>();
        builder.Services.AddTransient<CoachPreferredWorkoutPlanPage>();
        builder.Services.AddTransient<CoachPreferredWorkoutPlanDetailsPage>();

#if DEBUG
        builder.Logging.AddDebug();
#endif

#if WINDOWS
        Microsoft.Maui.Handlers.DatePickerHandler.Mapper.AppendToMapping("StretchWidth", (handler, _) =>
        {
            handler.PlatformView.HorizontalAlignment = Microsoft.UI.Xaml.HorizontalAlignment.Stretch;
        });
#endif

        return builder.Build();
    }

    private static IConfiguration LoadConfiguration()
    {
        using var stream = FileSystem.OpenAppPackageFileAsync("appsettings.json").GetAwaiter().GetResult();
        using var memory = new MemoryStream();
        stream.CopyTo(memory);
        memory.Position = 0;

        return new ConfigurationBuilder().AddJsonStream(memory).Build();
    }
}