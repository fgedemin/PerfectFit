using PerfectFit.UI.Views;
using PerfectFit.UI.Views.CoachV;
using PerfectFit.UI.Views.DashboardV;
using PerfectFit.UI.Views.MealPlanV;
using PerfectFit.UI.Views.WorkoutPlanV;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

using Xamarin.Forms;
using Xamarin.Forms.Xaml;

namespace PerfectFit.UI
{
    public partial class AppShell : Shell
    {
        public AppShell()
        {
            InitializeComponent();

            Routing.RegisterRoute(nameof(LoginPage), typeof(LoginPage));
            Routing.RegisterRoute(nameof(RegisterPage), typeof(RegisterPage));
            Routing.RegisterRoute(nameof(DashboardPage), typeof(DashboardPage));
            Routing.RegisterRoute(nameof(MealPlanPage), typeof(MealPlanPage));
            Routing.RegisterRoute(nameof(EditPersonalInformationPage), typeof(EditPersonalInformationPage));
            Routing.RegisterRoute(nameof(ChangePasswordPage), typeof(ChangePasswordPage));
            Routing.RegisterRoute(nameof(RecordBmiPage), typeof(RecordBmiPage));
            Routing.RegisterRoute(nameof(BmiPage), typeof(BmiPage));
            Routing.RegisterRoute(nameof(LoadingPage), typeof(LoadingPage));
            Routing.RegisterRoute(nameof(MealPlanDetailsPage), typeof(MealPlanDetailsPage));
            Routing.RegisterRoute(nameof(MealDetailsPage), typeof(MealDetailsPage));
            Routing.RegisterRoute(nameof(MealsTodayPage), typeof(MealsTodayPage));
            Routing.RegisterRoute(nameof(RecordMealTodayPage), typeof(RecordMealTodayPage));
            Routing.RegisterRoute(nameof(SelectedMealPlanDetailsPage), typeof(SelectedMealPlanDetailsPage));
            Routing.RegisterRoute(nameof(RateMealPlanPage), typeof(RateMealPlanPage));
            Routing.RegisterRoute(nameof(CoachDetailsPage), typeof(CoachDetailsPage));
            Routing.RegisterRoute(nameof(SelectedCoachDetailsPage), typeof(SelectedCoachDetailsPage));
            Routing.RegisterRoute(nameof(RateCoachPage), typeof(RateCoachPage));
            Routing.RegisterRoute(nameof(CoachPreferredMealPlanPage), typeof(CoachPreferredMealPlanPage));
            Routing.RegisterRoute(nameof(CoachPreferredMealPlanDetailsPage), typeof(CoachPreferredMealPlanDetailsPage));
            Routing.RegisterRoute(nameof(WorkoutPlanDetailsPage), typeof(WorkoutPlanDetailsPage));
            Routing.RegisterRoute(nameof(CoachPreferredWorkoutPlanPage), typeof(CoachPreferredWorkoutPlanPage));
            Routing.RegisterRoute(nameof(CoachPreferredWorkoutPlanDetailsPage), typeof(CoachPreferredWorkoutPlanDetailsPage));
            Routing.RegisterRoute(nameof(WorkoutSessionPage), typeof(WorkoutSessionPage));
            Routing.RegisterRoute(nameof(ActivityPage), typeof(ActivityPage));
        }
    }
}