using PerfectFit.UI.Models.Responses.MealPlans;
using PerfectFit.UI.Models.Responses.WorkoutPlans;
using System;
using System.Collections.Generic;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.UI.Contracts.Services
{
    public interface IWorkoutService
    {
        Task<List<WorkoutPlan>> GetWorkoutPlansAsync(bool forceRefresh = false);
        Task AddWorkoutSession(Models.Requests.WorkoutSession workoutSession);
    }
}
