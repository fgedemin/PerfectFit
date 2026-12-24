using Microsoft.Toolkit.Mvvm.ComponentModel;
using Microsoft.Toolkit.Mvvm.Messaging;
using PerfectFit.UI.Messages;
using PerfectFit.UI.Models.Responses.MealPlans;

namespace PerfectFit.UI.ViewModels
{
    public class MealDetailsViewModel : ObservableObject
    {
        private Meal meal;

        public Meal Meal
        {
            get => meal;
            set => SetProperty(ref meal, value);
        }

        public MealDetailsViewModel()
        {
            Meal = new Meal();

            WeakReferenceMessenger.Default.Register<MealDetailsViewModel, MealMessage, int>(this, 1, (r, v) => r.Meal = v.Value);
        }
    }
}
