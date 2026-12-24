using Microsoft.Toolkit.Mvvm.ComponentModel;
using Microsoft.Toolkit.Mvvm.Input;
using Microsoft.Toolkit.Mvvm.Messaging;
using PerfectFit.UI.Contracts.Services;
using PerfectFit.UI.Messages;
using PerfectFit.UI.Models.Enums;
using PerfectFit.UI.Models.Requests;
using PerfectFit.UI.Models.Responses.MealPlans;
using PerfectFit.UI.Utility;
using PerfectFit.UI.Views;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.Linq;
using System.Net;
using System.Text;
using System.Threading;
using System.Threading.Tasks;
using Xamarin.CommunityToolkit.UI.Views;

namespace PerfectFit.UI.ViewModels
{
    public class MealsTodayViewModel : ObservableObject
    {
        private readonly IAuthService authService;
        private readonly IMealPlanService mealPlanService;
        private readonly INavigationService navigationService;
        private readonly IDialogService dialogService;
        private LayoutState currentState;
        private ObservableCollection<MarkedMeal> markedMeals;
        private MarkedMeal selectedMarkedMeal;
        private readonly MealToday mealToday;

        public LayoutState CurrentState
        {
            get => currentState;
            set => SetProperty(ref currentState, value);
        }

        public ObservableCollection<MarkedMeal> MarkedMeals
        {
            get => markedMeals;
            set => SetProperty(ref markedMeals, value);
        }

        public MarkedMeal SelectedMarkedMeal
        {
            get => selectedMarkedMeal;
            set
            {
                SetProperty(ref selectedMarkedMeal, value);
                mealToday.MealType = value?.Meal?.MealType ?? default;
            }
        }

        public IRelayCommand RecordMealTakenTodayCommand { get; }
        public IRelayCommand RemoveMealTakenTodayCommand { get; }

        public MealsTodayViewModel(IAuthService authService, IMealPlanService mealPlanService, INavigationService navigationService, IDialogService dialogService)
        {
            CurrentState = LayoutState.None;
            MarkedMeals = new ObservableCollection<MarkedMeal>();
            mealToday = new MealToday();

            RecordMealTakenTodayCommand = new AsyncRelayCommand(RecordMealTakenToday);
            RemoveMealTakenTodayCommand = new AsyncRelayCommand(RemoveMealTakenToday);

            this.authService = authService;
            this.mealPlanService = mealPlanService;
            this.navigationService = navigationService;
            this.dialogService = dialogService;

            WeakReferenceMessenger.Default.Register<MealsTodayViewModel, UpdateMealsTodayMessage, int>(this, 1, async (r, v) => await LoadMealsToday(false));
        }

        private async Task RecordMealTakenToday()
        {
            try
            {
                await LoadingIndicator.Show("Recording Meal taken today...");
                await mealPlanService.TakeMealTodayAsync(mealToday);
                await LoadingIndicator.Hide();
                await LoadMealsToday(true);
            }
            catch (HttpRequestExceptionEx ex)
            {
                if (ex.StatusCode == HttpStatusCode.Unauthorized)
                {
                    await dialogService.DisplayMessageAsync("Unauthorized", ex.Message);
                    await navigationService.NavigateToRootAsync(nameof(LoginPage));
                    return;
                }

                CurrentState = LayoutState.Error;
                await LoadingIndicator.Hide();
            }
            catch { }
            
        }

        private async Task RemoveMealTakenToday()
        {
            try
            {
                await LoadingIndicator.Show("Removing Meal taken today...");
                await mealPlanService.RemoveMealTodayAsync(mealToday);
                await LoadingIndicator.Hide();
                await LoadMealsToday(true);
            }
            catch (HttpRequestExceptionEx ex)
            {
                if (ex.StatusCode == HttpStatusCode.Unauthorized)
                {
                    await LoadingIndicator.Hide();

                    await dialogService.DisplayMessageAsync("Unauthorized", ex.Message);
                    await navigationService.NavigateToRootAsync(nameof(LoginPage));
                    return;
                }

                CurrentState = LayoutState.Error;
                await LoadingIndicator.Hide();
            }
            catch { }
        }

        private async Task LoadMealsToday(bool forceRefresh)
        {
            try
            {
                CurrentState = LayoutState.Loading;
                var list = await mealPlanService.GetMealsTodayAsync(forceRefresh);
                MarkedMeals = new ObservableCollection<MarkedMeal>(list);
                SelectedMarkedMeal = MarkedMeals.FirstOrDefault();

                CurrentState = LayoutState.None;
            }
            catch (HttpRequestExceptionEx ex)
            {
                if (ex.StatusCode == HttpStatusCode.Unauthorized)
                {
                    await dialogService.DisplayMessageAsync("Unauthorized", ex.Message);
                    await navigationService.NavigateToRootAsync(nameof(LoginPage));
                    return;
                }

                CurrentState = LayoutState.Error;
            }
            catch
            {
                CurrentState = LayoutState.Error;

            }
        }
    }
}
