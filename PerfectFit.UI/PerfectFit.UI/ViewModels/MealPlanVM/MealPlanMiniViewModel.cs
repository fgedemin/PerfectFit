using Microsoft.Toolkit.Mvvm.ComponentModel;
using Microsoft.Toolkit.Mvvm.Input;
using Microsoft.Toolkit.Mvvm.Messaging;
using PerfectFit.UI.Contracts.Services;
using PerfectFit.UI.Messages;
using PerfectFit.UI.Models.Responses.MealPlans;
using PerfectFit.UI.ViewModels.MealPlanVM;
using PerfectFit.UI.Views;
using PerfectFit.UI.Views.MealPlanV;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.UI.ViewModels
{
    public class MealPlanMiniViewModel : ObservableObject
    {
        private readonly INavigationService navigationService;
        private MealPlan selectedMealPlan;
        private string selectedMealPlanName;
        private string headerImage;
        private double averageRatings;
        private bool hasData;

        public string SelectedMealPlanName
        {
            get => selectedMealPlanName;
            set => SetProperty(ref selectedMealPlanName, value);
        }

        public double AverageRatings
        {
            get => averageRatings;
            set => SetProperty(ref averageRatings, value);
        }

        public string HeaderImage
        {
            get => headerImage;
            set => SetProperty(ref headerImage, value);
        }

        public bool HasData
        {
            get => hasData;
            set => SetProperty(ref hasData, value);
        }

        public IRelayCommand ViewSelectedMealPlanCommand { get; }
        public IRelayCommand ViewMealsTodayCommand { get; }

        public MealPlanMiniViewModel(INavigationService navigationService)
        {
            this.navigationService = navigationService;
            
            ViewSelectedMealPlanCommand = new AsyncRelayCommand(ViewSelectedMealPlan);
            ViewMealsTodayCommand = new AsyncRelayCommand(ViewMealsToday);

            WeakReferenceMessenger.Default.Register<MealPlanMiniViewModel, MealPlanMessage, int>(this, 1, (r, v) => r.GetSelectedMealPlan(v));
        }

        private async Task ViewSelectedMealPlan()
        {
            await navigationService.NavigateAsync(nameof(SelectedMealPlanDetailsPage));
            WeakReferenceMessenger.Default.Send(new MealPlanMessage(selectedMealPlan), 2);
            WeakReferenceMessenger.Default.Send(new MealPlanMessage(selectedMealPlan), 4);
        }

        private async Task ViewMealsToday()
        {
            await navigationService.NavigateAsync(nameof(MealsTodayPage));
            WeakReferenceMessenger.Default.Send(new UpdateMealsTodayMessage(), 1);
        }

        public void GetSelectedMealPlan(MealPlanMessage message)
        {
            selectedMealPlan = message.Value;
            HasData = selectedMealPlan != null;

            if (HasData)
            {
                SelectedMealPlanName = selectedMealPlan.Name;
                AverageRatings = selectedMealPlan.AverageRatings;
            }
        }
    }
}
