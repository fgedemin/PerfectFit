using Microsoft.Toolkit.Mvvm.ComponentModel;
using Microsoft.Toolkit.Mvvm.Input;
using Microsoft.Toolkit.Mvvm.Messaging;
using PerfectFit.UI.Contracts.Services;
using PerfectFit.UI.Messages;
using PerfectFit.UI.Models.Responses.MealPlans;
using PerfectFit.UI.Utility;
using PerfectFit.UI.Views;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Text;
using System.Threading.Tasks;
using Xamarin.CommunityToolkit.UI.Views;
using Xamarin.Forms;

namespace PerfectFit.UI.ViewModels
{
    public class MealPlanViewModel : ObservableObject
    {
        private readonly IMealPlanService mealPlanService;
        private readonly INavigationService navigationService;
        private readonly IDialogService dialogService;
        private MealPlan selectedMealPlan;
        private ObservableCollection<MealPlan> mealPlanList;
        private LayoutState currentState;
        private string errorMessage;

        public string ErrorMessage
        {
            get => errorMessage;
            set => SetProperty(ref errorMessage, value);
        }

        public LayoutState CurrentState
        {
            get => currentState;
            set => SetProperty(ref currentState, value);
        }

        public MealPlan SelectedMealPlan
        {
            get => selectedMealPlan;
            set => SetProperty(ref selectedMealPlan, value);
        }

        public ObservableCollection<MealPlan> MealPlanList
        {
            get => mealPlanList;
            set => SetProperty(ref mealPlanList, value);
        }

        public IRelayCommand LoadMealPlanCommand { get; }
        public IRelayCommand ViewMealPlanDetails { get; }

        public MealPlanViewModel(IMealPlanService mealPlanService, INavigationService navigationService, IDialogService dialogService)
        {
            this.mealPlanService = mealPlanService;
            this.navigationService = navigationService;
            this.dialogService = dialogService;
            selectedMealPlan = null;
            MealPlanList = new ObservableCollection<MealPlan>();

            LoadMealPlanCommand = new AsyncRelayCommand(LoadMealPlan);
            ViewMealPlanDetails = new AsyncRelayCommand<MealPlan>(ViewSelectedMealPlanOnList);

            WeakReferenceMessenger.Default.Register<MealPlanViewModel, UpdateMealPlanMessage, int>(this, 1, async (r, v) => await r.UpdateMealPlan());
            WeakReferenceMessenger.Default.Register<MealPlanViewModel, UpdateMealPlanListMessage, int>(this, 1, async (r, v) => await r.UpdateMealPlanList());
        }

        private async Task ViewSelectedMealPlanOnList(MealPlan mealPlan)
        {
            await navigationService.NavigateAsync(nameof(MealPlanDetailsPage));
            WeakReferenceMessenger.Default.Send(new MealPlanMessage(mealPlan), 2);
            WeakReferenceMessenger.Default.Send(new MealPlanMessage(mealPlan), 3);
            WeakReferenceMessenger.Default.Send(new EntityIDMessage(selectedMealPlan?.MealPlanID), 100);
        }

        private async Task LoadMealPlan()
        {
            try
            {
                CurrentState = LayoutState.Loading;

                var list = await mealPlanService.GetAllMealPlansAsync();
                SelectedMealPlan = await mealPlanService.GetSelectedMealPlanAsync();
                MealPlanList = list != null ? new ObservableCollection<MealPlan>(list) : new ObservableCollection<MealPlan>();

                WeakReferenceMessenger.Default.Send(new MealPlanMessage(SelectedMealPlan), 1);

                CurrentState = LayoutState.None;
            }
            catch (HttpRequestException ex)
            {
                CurrentState = LayoutState.Error;
                ErrorMessage = ex.Message;
            }
            catch
            {
                CurrentState = LayoutState.Error;
                ErrorMessage = "An unknown error occured.";
            }
        }

        private async Task UpdateMealPlan()
        {
            try
            {
                CurrentState = LayoutState.Loading;

                SelectedMealPlan = await mealPlanService.GetSelectedMealPlanAsync(true);

                WeakReferenceMessenger.Default.Send(new MealPlanMessage(SelectedMealPlan), 1);

                CurrentState = LayoutState.None;
            }
            catch
            {
                CurrentState = LayoutState.Error;
                ErrorMessage = "An unknown error occured.";
            }
        }

        private async Task UpdateMealPlanList()
        {
            try
            {
                CurrentState = LayoutState.Loading;

                var list = await mealPlanService.GetAllMealPlansAsync(true);
                MealPlanList = new ObservableCollection<MealPlan>(list);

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
