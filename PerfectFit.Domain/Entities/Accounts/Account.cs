using Ardalis.GuardClauses;
using PerfectFit.Domain.Common;
using PerfectFit.Domain.Entities.Activities;
using PerfectFit.Domain.Entities.Coaches;
using PerfectFit.Domain.Entities.MealPlans;
using PerfectFit.Domain.Entities.MealPlans.Enums;
using PerfectFit.Domain.Entities.Shared;
using PerfectFit.Domain.Entities.Workouts;
using PerfectFit.Domain.Extensions;
using System;
using System.Collections.Generic;
using System.Linq;

namespace PerfectFit.Domain.Entities.Accounts
{
    public class Account : Entity
    {
        private string emailAddress;
        private string password;
        private PersonalInformation personalInformation;
        private MealPlan? selectedMealPlan;
        private readonly List<Anthropometry> anthropometries;
        private readonly List<RefreshToken> refreshTokens;
        private readonly List<Activity> activities;

        public string EmailAddress
        {
            get => emailAddress;
            set => emailAddress = Guard.Against.NullOrWhiteSpace(value.Trim(), nameof(EmailAddress));
        }

        public string Password
        {
            get => password;
            set => password = Guard.Against.InvalidPasswordRequirements(value.Trim(), nameof(Password));
        }

        public PersonalInformation PersonalInformation
        {
            get => personalInformation;
            set => personalInformation = Guard.Against.Null(value, nameof(PersonalInformation));
        }

        public MealPlan? SelectedMealPlan
        {
            get => selectedMealPlan;
            set
            {
                if (selectedMealPlan == value)
                    return;

                selectedMealPlan = value;
            }
        }

        public Coach? SelectedCoach { get; set; }

        public IReadOnlyCollection<Anthropometry> Anthropometries => anthropometries.AsReadOnly();
        public IReadOnlyCollection<RefreshToken> RefreshTokens => refreshTokens.AsReadOnly();
        public IReadOnlyCollection<Activity> Activities => activities;

        private Account() // EF Core
        {
            anthropometries = new();
            refreshTokens = new();
            activities = new();
        }

        internal Account(string emailAddress, string password, PersonalInformation personalInformation)
        {
            EmailAddress = emailAddress;
            Password = password;
            PersonalInformation = personalInformation;
        }

        public bool IsPasswordMatch(string password)
        {
            return Password == password.Trim();
        }

        public void AddAnthropometry(float height, float weight)
        {
            anthropometries.Add(new(height, weight));
        }

        public void ClearAnthropometries()
        {
            if (anthropometries.Count > 0)
                anthropometries.Clear();
        }

        public void AddRefreshToken(string refreshToken)
        {
            refreshTokens.Add(refreshToken);
        }

        public void RemoveRefreshToken(string refreshToken)
        {
            refreshTokens.RemoveAll(e => e.Value == refreshToken);
        }

        public void ClearRefreshTokens()
        {
            if (refreshTokens.Count > 0)
                refreshTokens.Clear();
        }

        public void AddMealTakenToday(Meal meal)
        {
            if (HasMealAlreadyTaken(meal))
                throw new ArgumentException(
                    paramName: nameof(meal),
                    message: $"Meal Type already exist!");

            activities.Add(meal);
        }

        public void RemoveMealTakenToday(Meal meal)
        {
            if (!HasMealAlreadyTaken(meal))
                throw new ArgumentException(
                    paramName: nameof(meal),
                    message: "Meal not yet taken!");

            activities.RemoveAll(
                e => e is MealActivity mct 
                && mct.DateRecorded.Date == DateTime.Today
                && mct.Meal == meal);
        }

        public void AddWorkoutSession(WorkoutSession workoutSession)
        {
            activities.Add(workoutSession);
        }

        public bool HasMealPlanSelected()
            => SelectedMealPlan != null;

        public bool HasCoachSelected()
            => SelectedCoach != null;

        public bool HasMealAlreadyTaken(Meal meal)
            => activities.Any(
                e => e is MealActivity mct 
                && mct.DateRecorded.Date == DateTime.Today
                && mct.Meal == meal);

        public IEnumerable<MealActivity> GetMealActivityHistories()
            => Activities.OfType<MealActivity>();

        public IEnumerable<WorkoutSessionActivity> GetWorkoutSessionActivityHistories()
            => Activities.OfType<WorkoutSessionActivity>();

        public static implicit operator Account((string emailAddress, string password, PersonalInformation personalInformation) value)
            => new(value.emailAddress, value.password, value.personalInformation);
    }
}
