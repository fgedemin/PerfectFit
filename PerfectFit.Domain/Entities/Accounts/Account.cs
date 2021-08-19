using Ardalis.GuardClauses;
using PerfectFit.Domain.Common;
using PerfectFit.Domain.Entities.CalorieTrackers;
using PerfectFit.Domain.Entities.Coaches;
using PerfectFit.Domain.Entities.MealPlans;
using PerfectFit.Domain.Entities.MealPlans.Enums;
using PerfectFit.Domain.Entities.Shared;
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
        private readonly List<CalorieTracker> calorieTrackers;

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
        public IReadOnlyCollection<CalorieTracker> CalorieTrackers => calorieTrackers
            .Select(e => e is MealCalorieTracker mct ? mct : null)
            .ToList()
            .AsReadOnly();

        private Account() // EF Core
        {
            anthropometries = new();
            refreshTokens = new();
            calorieTrackers = new();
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

        // HACK: Method use case not yet tested
        public void AddMealTakenToday(Meal meal)
        {
            if (HasMealAlreadyTaken(meal))
                throw new ArgumentException(
                    paramName: nameof(meal),
                    message: $"Meal Type already exist!");

            calorieTrackers.Add(meal);
        }

        // HACK: Method use case not yet tested
        public void RemoveMealTakenToday(Meal meal)
        {
            if (!HasMealAlreadyTaken(meal))
                throw new ArgumentException(
                    paramName: nameof(meal),
                    message: "Meal not yet taken!");

            calorieTrackers.RemoveAll(
                e => e is MealCalorieTracker mct 
                && mct.DateRecorded.Date == DateTime.Today
                && mct.Meal == meal);
        }

        public bool HasMealPlanSelected()
            => SelectedMealPlan != null;

        public bool HasMealAlreadyTaken(Meal meal)
            => calorieTrackers.Any(
                e => e is MealCalorieTracker mct 
                && mct.DateRecorded.Date == DateTime.Today
                && mct.Meal == meal);

        public IEnumerable<MealCalorieTracker> MealCalorieTrackers
            => CalorieTrackers.OfType<MealCalorieTracker>();

        // TODO: Add WorkoutCalorieTrackers Property

        public static implicit operator Account((string emailAddress, string password, PersonalInformation personalInformation) value)
            => new(value.emailAddress, value.password, value.personalInformation);
    }
}
