using Microsoft.Toolkit.Mvvm.ComponentModel;
using Microsoft.Toolkit.Mvvm.Messaging;
using PerfectFit.UI.Messages;
using PerfectFit.UI.Models.Responses.WorkoutPlans;
using System;
using System.Collections.Generic;
using System.Text;

namespace PerfectFit.UI.ViewModels.WorkoutPlanVM
{
    public class WorkoutPlanDetailsControlViewModel : ObservableObject
    {
        private WorkoutPlan workoutPlan;

        public WorkoutPlan WorkoutPlan
        {
            get => workoutPlan;
            set => SetProperty(ref workoutPlan, value);
        }

        public WorkoutPlanDetailsControlViewModel()
        {
            workoutPlan = new WorkoutPlan();

            WeakReferenceMessenger.Default.Register<WorkoutPlanDetailsControlViewModel, WorkoutPlanMessage, int>(this, 1, (r, v) => r.WorkoutPlan = v.Value);
        }
    }
}
