using PerfectFit.UI.Contracts.Services;
using PerfectFit.UI.Extensions;
using PerfectFit.UI.Models.Requests;
using PerfectFit.UI.Models.Responses;
using PerfectFit.UI.Utility;
using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Net;
using System.Net.Http;
using System.Net.Http.Headers;
using System.Text;
using System.Text.Json;
using System.Threading;
using System.Threading.Tasks;
using System.Linq;
using Xamarin.Forms;
using PerfectFit.UI.Models.Responses.Accounts;
using MonkeyCache;
using MonkeyCache.LiteDB;
using Xamarin.Essentials;
using PerfectFit.UI.Helpers;
using PerfectFit.UI.Models.Responses.MealPlans;
using PerfectFit.UI.Models.Responses.Coaches;
using PerfectFit.UI.Models.Responses.WorkoutPlans;

namespace PerfectFit.UI.Services
{
    public class RestService
        : IAuthService
        , IAccountService
        , IMealPlanService
        , ICoachService
        , IWorkoutService
        , IDisposable
    {
        private bool disposed = false;
        private readonly HttpClient httpClient;

        public RestService()
        {
            httpClient = new HttpClient() { BaseAddress = new Uri("https://perfectfit.azurewebsites.net") };
            httpClient.DefaultRequestHeaders.Clear();
            httpClient.DefaultRequestHeaders.Accept.Add(new MediaTypeWithQualityHeaderValue(WebApiConstants.MEDIA_TYPE));
        }

        #region IDisposable Implementation
        protected virtual void Dispose(bool disposing)
        {
            if (disposed)
                return;

            if (disposing)
                httpClient?.Dispose();

            disposed = true;
        }

        public void Dispose()
        {
            Dispose(true);
            GC.SuppressFinalize(this);
        }
        #endregion

        public async Task LoginAsync(LoginAccount login, CancellationToken cancellationToken = default)
        {
            var httpRequest = CreateRequest(HttpMethod.Post, WebApiConstants.ACCOUNT_LOGIN, login);

            using (var result = await httpClient.SendAsync(httpRequest, cancellationToken))
            {
                var jsonResult = await result.Content.ReadAsStringAsync();

                HandleErrors(result, jsonResult);

                var obj = JsonSerializer.Deserialize<AccountToken>(jsonResult);

                Barrel.Current.Add(WebApiConstants.ACCESS_TOKEN, obj.Access, CacheConstants.TimeOfExpiry);
            }
        }

        public async Task LogoutAsync(CancellationToken cancellationToken = default)
        {
            var token = Barrel.Current.Get<string>(WebApiConstants.ACCESS_TOKEN);

            var httpRequest = CreateRequest(HttpMethod.Delete, WebApiConstants.ACCOUNT_LOGOUT, token: token);

            using (var result = await httpClient.SendAsync(httpRequest, cancellationToken))
            {
                HandleErrors(result, null);

                Barrel.Current.EmptyAll();
            }
        }

        public async Task RegisterAsync(RegisterAccount register, CancellationToken cancellationToken = default)
        {
            var httpRequest = CreateRequest(HttpMethod.Post, "account/register", register);

            using (var result = await httpClient.SendAsync(httpRequest, cancellationToken))
            {
                var jsonResult = await result.Content.ReadAsStringAsync();

                HandleErrors(result, jsonResult);
            }
        }

        public async Task<Account> GetAccountAsync(bool forceRefresh = false)
        {
            if (!forceRefresh && !Barrel.Current.IsExpired(WebApiConstants.ACCOUNT))
            {
                return Barrel.Current.Get<Account>(WebApiConstants.ACCOUNT);
            }

            var token = Barrel.Current.Get<string>(WebApiConstants.ACCESS_TOKEN);

            var httpRequest = CreateRequest(HttpMethod.Get, WebApiConstants.ACCOUNT, token: token);

            using (var result = await httpClient.SendAsync(httpRequest))
            {
                var rawJson = await result.Content.ReadAsStringAsync();

                HandleErrors(result, rawJson);

                var account = JsonSerializer.Deserialize<Account>(rawJson);
                Barrel.Current.Add(WebApiConstants.ACCOUNT, account, CacheConstants.TimeOfExpiry);

                return account;
            }
        }

        public async Task UpdatePasswordAsync(UpdatePassword request)
        {
            var token = Barrel.Current.Get<string>(WebApiConstants.ACCESS_TOKEN);

            var httpRequest = CreateRequest(HttpMethod.Put, WebApiConstants.ACCOUNT, request, token: token);

            using (var result = await httpClient.SendAsync(httpRequest))
            {
                var rawJson = await result.Content.ReadAsStringAsync();

                HandleErrors(result, rawJson);
            }
        }

        public async Task UpdatePersonalInformationAsync(UpdatePersonalInformation request)
        {
            var token = Barrel.Current.Get<string>(WebApiConstants.ACCESS_TOKEN);

            var httpRequest = CreateRequest(HttpMethod.Put, WebApiConstants.ACCOUNT_PERSONAL_INFORMATION, request, token: token);

            using (var result = await httpClient.SendAsync(httpRequest))
            {
                var rawJson = await result.Content.ReadAsStringAsync();

                HandleErrors(result, rawJson);
            }
        }

        public async Task AddAnthropometryAsync(AddAnthropometry request)
        {
            var token = Barrel.Current.Get<string>(WebApiConstants.ACCESS_TOKEN);

            var httpRequest = CreateRequest(HttpMethod.Post, WebApiConstants.ACCOUNT_ANTHROPOMETRY, request, token: token);

            using (var result = await httpClient.SendAsync(httpRequest))
            {
                var rawJson = await result.Content.ReadAsStringAsync();

                HandleErrors(result, rawJson);
            }
        }

        public async Task ClearAllAnthropometriesAsync()
        {
            var token = Barrel.Current.Get<string>(WebApiConstants.ACCESS_TOKEN);

            var httpRequest = CreateRequest(HttpMethod.Delete, WebApiConstants.ACCOUNT_ANTHROPOMETRY, token: token);

            using (var result = await httpClient.SendAsync(httpRequest))
            {
                var rawJson = await result.Content.ReadAsStringAsync();

                HandleErrors(result, rawJson);
            }
        }



        private static HttpRequestMessage CreateRequest(HttpMethod method, string uri, object request = null, string token = null)
        {
            var httpRequestMessage = new HttpRequestMessage(method, uri);

            if (request != null)
            {
                var jsonRequest = JsonSerializer.Serialize(request);

                httpRequestMessage.Content = new StringContent(
                    jsonRequest,
                    Encoding.UTF8,
                    WebApiConstants.MEDIA_TYPE);
            }

            if (!string.IsNullOrWhiteSpace(token))
            {
                httpRequestMessage.Headers.Authorization = new AuthenticationHeaderValue("Bearer", token);
            }

            return httpRequestMessage;
        }

        private static void HandleErrors(HttpResponseMessage response, string jsonResult)
        {
            if (!response.IsSuccessStatusCode)
            {
                switch (response.StatusCode)
                {
                    case HttpStatusCode.Unauthorized:
                        throw new HttpRequestExceptionEx(response.StatusCode, "Session Timeout. Login again to gain access.");
                    case HttpStatusCode.BadRequest:
                        if (jsonResult.JsonTryParse(out InvalidModelStateResponse invalidModelStateResponse))
                        {
                            throw new HttpRequestExceptionEx(response.StatusCode, invalidModelStateResponse.ToString());
                        }

                        if (jsonResult.JsonTryParse(out ErrorResponse errorResponse))
                        {
                            throw new HttpRequestExceptionEx(response.StatusCode, errorResponse.ErrorMessage);
                        }
                        goto default;
                    default:
                        throw new HttpRequestExceptionEx(response.StatusCode, "An error occured.");
                }               
            }
        }

        public async Task<List<MealPlan>> GetAllMealPlansAsync(bool forceRefresh = false)
        {
            if (!forceRefresh && !Barrel.Current.IsExpired(WebApiConstants.MEAL_PLANS))
            {
                return Barrel.Current.Get<List<MealPlan>>(WebApiConstants.MEAL_PLANS);
            }

            var token = Barrel.Current.Get<string>(WebApiConstants.ACCESS_TOKEN);

            var httpRequest = CreateRequest(HttpMethod.Get, WebApiConstants.MEAL_PLANS, token: token);

            using (var result = await httpClient.SendAsync(httpRequest))
            {
                var rawJson = await result.Content.ReadAsStringAsync();

                HandleErrors(result, rawJson);

                if (string.IsNullOrWhiteSpace(rawJson))
                {
                    return null;
                }

                var list = JsonSerializer.Deserialize<List<MealPlan>>(rawJson);

                Barrel.Current.Add(WebApiConstants.MEAL_PLANS, list, CacheConstants.TimeOfExpiry);

                return list;
            }
        }

        public async Task<MealPlan> GetSelectedMealPlanAsync(bool forceRefresh = false)
        {
            if (!forceRefresh && Barrel.Current.Exists(CacheConstants.SELECTED_MEAL_PLAN_ID) 
                && !Barrel.Current.IsExpired(CacheConstants.SELECTED_MEAL_PLAN_ID))
            {
                var mealPlanID = Barrel.Current.Get<Guid>(CacheConstants.SELECTED_MEAL_PLAN_ID);

                if (mealPlanID == Guid.Empty)
                {
                    return null;
                }

                if (!Barrel.Current.IsExpired(WebApiConstants.MEAL_PLAN_SELECTED))
                {
                    var mealPlan = Barrel.Current.Get<MealPlan>(WebApiConstants.MEAL_PLAN_SELECTED);

                    if (mealPlanID == mealPlan.MealPlanID)
                    {
                        return mealPlan;
                    }
                }
            }

            var token = Barrel.Current.Get<string>(WebApiConstants.ACCESS_TOKEN);

            var httpRequest = CreateRequest(HttpMethod.Get, WebApiConstants.MEAL_PLAN_SELECTED, token: token);

            using (var result = await httpClient.SendAsync(httpRequest))
            {
                var rawJson = await result.Content.ReadAsStringAsync();

                HandleErrors(result, rawJson);

                if (string.IsNullOrWhiteSpace(rawJson))
                {
                    Barrel.Current.Add(CacheConstants.SELECTED_MEAL_PLAN_ID, Guid.Empty, CacheConstants.TimeOfExpiry);
                    return null;
                }

                var selectedMealPlan = JsonSerializer.Deserialize<MealPlan>(rawJson);

                Barrel.Current.Add(CacheConstants.SELECTED_MEAL_PLAN_ID, selectedMealPlan.MealPlanID, CacheConstants.TimeOfExpiry);
                Barrel.Current.Add(WebApiConstants.MEAL_PLAN_SELECTED, selectedMealPlan, CacheConstants.TimeOfExpiry);

                return selectedMealPlan;
            }
        }

        public async Task SetMealPlanAsync(Guid mealPlanID)
        {
            var token = Barrel.Current.Get<string>(WebApiConstants.ACCESS_TOKEN);

            var httpRequest = CreateRequest(HttpMethod.Post, $"{WebApiConstants.MEAL_PLANS}?id={mealPlanID}", token: token);

            using (var result = await httpClient.SendAsync(httpRequest))
            {
                var rawJson = await result.Content.ReadAsStringAsync();

                HandleErrors(result, rawJson);

                var id = JsonSerializer.Deserialize<Guid>(rawJson);

                Barrel.Current.Add(CacheConstants.SELECTED_MEAL_PLAN_ID, id, CacheConstants.TimeOfExpiry);
            }
        }

        public async Task RemoveMealPlanAsync()
        {
            var token = Barrel.Current.Get<string>(WebApiConstants.ACCESS_TOKEN);

            var httpRequest = CreateRequest(HttpMethod.Delete, WebApiConstants.MEAL_PLANS, token: token);

            using (var result = await httpClient.SendAsync(httpRequest))
            {
                var rawJson = await result.Content.ReadAsStringAsync();

                HandleErrors(result, rawJson);

                Barrel.Current.Add(CacheConstants.SELECTED_MEAL_PLAN_ID, Guid.Empty, CacheConstants.TimeOfExpiry);
            }
        }

        public async Task<List<MarkedMeal>> GetMealsTodayAsync(bool forceRefresh = false)
        {
            if (!forceRefresh 
                && Barrel.Current.Exists(CacheConstants.SELECTED_MEAL_PLAN_ID) 
                && !Barrel.Current.IsExpired(CacheConstants.SELECTED_MEAL_PLAN_ID)
                && Barrel.Current.Exists(CacheConstants.CURRENT_DATE)
                && !Barrel.Current.IsExpired(CacheConstants.CURRENT_DATE))
            {
                var mealPlanID = Barrel.Current.Get<Guid>(CacheConstants.SELECTED_MEAL_PLAN_ID);
                var currentDate = Barrel.Current.Get<DateTime>(CacheConstants.CURRENT_DATE);

                if (mealPlanID == Guid.Empty)
                {
                    return new List<MarkedMeal>();
                }

                if (DateTime.Now.Date == currentDate.Date && !Barrel.Current.IsExpired(WebApiConstants.MEALS_TODAY))
                {
                    var mealsToday = Barrel.Current.Get<MealsToday>(WebApiConstants.MEALS_TODAY);

                    if (mealPlanID == mealsToday.MealPlanID)
                    {
                        return mealsToday.MarkedMeals;
                    }
                }
            }

            var token = Barrel.Current.Get<string>(WebApiConstants.ACCESS_TOKEN);

            var httpRequest = CreateRequest(HttpMethod.Get, WebApiConstants.MEALS_TODAY, token: token);

            using (var result = await httpClient.SendAsync(httpRequest))
            {
                var rawJson = await result.Content.ReadAsStringAsync();

                HandleErrors(result, rawJson);

                var mealsToday = JsonSerializer.Deserialize<MealsToday>(rawJson);

                Barrel.Current.Add(WebApiConstants.MEALS_TODAY, mealsToday, CacheConstants.TimeOfExpiry);
                Barrel.Current.Add(CacheConstants.CURRENT_DATE, DateTime.Now, CacheConstants.TimeOfExpiry);

                return mealsToday.MarkedMeals;
            }
        }

        public async Task TakeMealTodayAsync(MealToday mealToday)
        {
            var token = Barrel.Current.Get<string>(WebApiConstants.ACCESS_TOKEN);

            var httpRequest = CreateRequest(HttpMethod.Post, WebApiConstants.MEALS, mealToday, token: token);

            using (var result = await httpClient.SendAsync(httpRequest))
            {
                var rawJson = await result.Content.ReadAsStringAsync();

                HandleErrors(result, rawJson);
            }
        }

        public async Task RemoveMealTodayAsync(MealToday mealToday)
        {
            var token = Barrel.Current.Get<string>(WebApiConstants.ACCESS_TOKEN);

            var httpRequest = CreateRequest(HttpMethod.Delete, WebApiConstants.MEALS, mealToday, token: token);

            using (var result = await httpClient.SendAsync(httpRequest))
            {
                var rawJson = await result.Content.ReadAsStringAsync();

                HandleErrors(result, rawJson);
            }
        }

        public async Task RateMealPlanAsync(AddRating addRating)
        {
            var token = Barrel.Current.Get<string>(WebApiConstants.ACCESS_TOKEN);

            var httpRequest = CreateRequest(HttpMethod.Put, WebApiConstants.MEAL_PLAN_RATE, addRating, token: token);

            using (var result = await httpClient.SendAsync(httpRequest))
            {
                var rawJson = await result.Content.ReadAsStringAsync();

                HandleErrors(result, rawJson);
            }
        }

        public async Task<List<Coach>> GetAllCoachesAsync(bool forceRefresh = false)
        {
            if (!forceRefresh && !Barrel.Current.IsExpired(WebApiConstants.COACHES))
            {
                return Barrel.Current.Get<List<Coach>>(WebApiConstants.COACHES);
            }

            var token = Barrel.Current.Get<string>(WebApiConstants.ACCESS_TOKEN);

            var httpRequest = CreateRequest(HttpMethod.Get, WebApiConstants.COACHES, token: token);

            using (var result = await httpClient.SendAsync(httpRequest))
            {
                var rawJson = await result.Content.ReadAsStringAsync();

                HandleErrors(result, rawJson);

                if (string.IsNullOrWhiteSpace(rawJson))
                {
                    return null;
                }

                var unflattenedList = JsonSerializer.Deserialize<List<Models.Responses.Coaches.Unflattened.Coach>>(rawJson);

                var flattenedList = unflattenedList.Select(e => Coach.Flatten(e)).ToList();

                Barrel.Current.Add(WebApiConstants.COACHES, flattenedList, CacheConstants.TimeOfExpiry);

                return flattenedList;
            }
        }

        public async Task<Coach> GetSelectedCoachAsync(bool forceRefresh = false)
        {
            if (!forceRefresh && Barrel.Current.Exists(CacheConstants.SELECTED_COACH_ID)
                && !Barrel.Current.IsExpired(CacheConstants.SELECTED_COACH_ID))
            {
                var coachID = Barrel.Current.Get<Guid>(CacheConstants.SELECTED_COACH_ID);

                if (coachID == Guid.Empty)
                {
                    return null;
                }

                if (!Barrel.Current.IsExpired(WebApiConstants.COACH_SELECTED))
                {
                    var coach = Barrel.Current.Get<Coach>(WebApiConstants.COACH_SELECTED);

                    if (coachID == coach.CoachID)
                    {
                        return coach;
                    }
                }
            }

            var token = Barrel.Current.Get<string>(WebApiConstants.ACCESS_TOKEN);

            var httpRequest = CreateRequest(HttpMethod.Get, WebApiConstants.COACH_SELECTED, token: token);

            using (var result = await httpClient.SendAsync(httpRequest))
            {
                var rawJson = await result.Content.ReadAsStringAsync();

                HandleErrors(result, rawJson);

                if (string.IsNullOrWhiteSpace(rawJson))
                {
                    Barrel.Current.Add(CacheConstants.SELECTED_COACH_ID, Guid.Empty, CacheConstants.TimeOfExpiry);
                    return null;
                }

                var unflattenedCoach = JsonSerializer.Deserialize<Models.Responses.Coaches.Unflattened.Coach>(rawJson);
                var flattenedCoach = Coach.Flatten(unflattenedCoach);

                Barrel.Current.Add(CacheConstants.SELECTED_COACH_ID, flattenedCoach.CoachID, CacheConstants.TimeOfExpiry);
                Barrel.Current.Add(WebApiConstants.COACH_SELECTED, flattenedCoach, CacheConstants.TimeOfExpiry);

                return flattenedCoach;
            }
        }

        public async Task SetCoachAsync(Guid coachID)
        {
            var token = Barrel.Current.Get<string>(WebApiConstants.ACCESS_TOKEN);

            var httpRequest = CreateRequest(HttpMethod.Post, $"{WebApiConstants.COACHES}?id={coachID}", token: token);

            using (var result = await httpClient.SendAsync(httpRequest))
            {
                var rawJson = await result.Content.ReadAsStringAsync();

                HandleErrors(result, rawJson);

                var id = JsonSerializer.Deserialize<Guid>(rawJson);

                Barrel.Current.Add(CacheConstants.SELECTED_COACH_ID, id, CacheConstants.TimeOfExpiry);
            }
        }

        public async Task RemoveCoachAsync()
        {
            var token = Barrel.Current.Get<string>(WebApiConstants.ACCESS_TOKEN);

            var httpRequest = CreateRequest(HttpMethod.Delete, WebApiConstants.COACHES, token: token);

            using (var result = await httpClient.SendAsync(httpRequest))
            {
                var rawJson = await result.Content.ReadAsStringAsync();

                HandleErrors(result, rawJson);

                Barrel.Current.Add(CacheConstants.SELECTED_COACH_ID, Guid.Empty, CacheConstants.TimeOfExpiry);
            }
        }

        public async Task RateCoachAsync(AddRating addRating)
        {
            var token = Barrel.Current.Get<string>(WebApiConstants.ACCESS_TOKEN);

            var httpRequest = CreateRequest(HttpMethod.Put, WebApiConstants.COACH_RATE, addRating, token: token);

            using (var result = await httpClient.SendAsync(httpRequest))
            {
                var rawJson = await result.Content.ReadAsStringAsync();

                HandleErrors(result, rawJson);
            }
        }

        public async Task<List<WorkoutPlan>> GetWorkoutPlansAsync(bool forceRefresh = false)
        {
            if (!forceRefresh && Barrel.Current.Exists(CacheConstants.SELECTED_COACH_ID)
                && !Barrel.Current.IsExpired(CacheConstants.SELECTED_COACH_ID))
            {
                var coachID = Barrel.Current.Get<Guid>(CacheConstants.SELECTED_COACH_ID);

                if (coachID == Guid.Empty)
                {
                    return new List<WorkoutPlan>();
                }

                if (!Barrel.Current.IsExpired(WebApiConstants.WORKOUT_PLANS))
                {
                    var workoutPlans = Barrel.Current.Get<CoachPreferredWorkoutPlan>(WebApiConstants.WORKOUT_PLANS);

                    if (workoutPlans.CoachID == coachID)
                    {
                        return workoutPlans.WorkoutPlans;
                    }
                }
            }

            var token = Barrel.Current.Get<string>(WebApiConstants.ACCESS_TOKEN);

            var httpRequest = CreateRequest(HttpMethod.Get, WebApiConstants.WORKOUT_PLANS, token: token);

            using (var result = await httpClient.SendAsync(httpRequest))
            {
                var rawJson = await result.Content.ReadAsStringAsync();

                HandleErrors(result, rawJson);

                if (result.StatusCode == HttpStatusCode.NoContent)
                {
                    Barrel.Current.Add(CacheConstants.SELECTED_COACH_ID, Guid.Empty, CacheConstants.TimeOfExpiry);
                    throw new HttpRequestExceptionEx(HttpStatusCode.NoContent, "Select a Coach first!");
                }

                var unflattenedWorkoutPlan = JsonSerializer.Deserialize<Models.Responses.WorkoutPlans.Unflattened.CoachPreferredWorkoutPlan>(rawJson);

                var flattenedWorkoutPlan = CoachPreferredWorkoutPlan.Flatten(unflattenedWorkoutPlan);

                Barrel.Current.Add(WebApiConstants.WORKOUT_PLANS, flattenedWorkoutPlan, CacheConstants.TimeOfExpiry);
                Barrel.Current.Add(CacheConstants.SELECTED_COACH_ID, flattenedWorkoutPlan.CoachID, CacheConstants.TimeOfExpiry);

                return flattenedWorkoutPlan.WorkoutPlans;
            }
        }

        public async Task AddWorkoutSession(Models.Requests.WorkoutSession workoutSession)
        {
            var token = Barrel.Current.Get<string>(WebApiConstants.ACCESS_TOKEN);

            var httpRequest = CreateRequest(HttpMethod.Post, WebApiConstants.WORKOUT, workoutSession, token: token);

            using (var result = await httpClient.SendAsync(httpRequest))
            {
                var rawJson = await result.Content.ReadAsStringAsync();

                HandleErrors(result, rawJson);

                if (result.StatusCode == HttpStatusCode.NoContent)
                {
                    throw new HttpRequestExceptionEx(result.StatusCode, string.Empty);
                }
            }
        }

        public async Task<List<Models.Responses.Activities.Activity>> GetActivitiesAsync(DateTime activityDate)
        {
            var token = Barrel.Current.Get<string>(WebApiConstants.ACCESS_TOKEN);

            var httpRequest = CreateRequest(HttpMethod.Get, $"{WebApiConstants.ACCOUNT_ACTIVITIES}?date={activityDate:yyyy/MM/dd}", token: token);

            using (var result = await httpClient.SendAsync(httpRequest))
            {
                var rawJson = await result.Content.ReadAsStringAsync();

                HandleErrors(result, rawJson);

                if (string.IsNullOrWhiteSpace(rawJson))
                {
                    return null;
                }

                var activities = JsonSerializer.Deserialize<List<Models.Responses.Activities.Activity>>(rawJson);

                return activities;
            }
        }

        public async Task VerifyAsync()
        {
            var token = Barrel.Current.Get<string>(WebApiConstants.ACCESS_TOKEN);

            var httpRequest = CreateRequest(HttpMethod.Get, "account/verify", token: token);

            using (var result = await httpClient.SendAsync(httpRequest))
            {
                var rawJson = await result.Content.ReadAsStringAsync();

                HandleErrors(result, rawJson);
            }
        }
    }
}
