using Microsoft.Toolkit.Mvvm.Messaging.Messages;
using PerfectFit.UI.Models.Responses.WorkoutPlans;
using System;
using System.Collections.Generic;
using System.Text;

namespace PerfectFit.UI.Messages
{
    public class WorkoutPlanListMessage : ValueChangedMessage<List<WorkoutPlan>>
    {
        public WorkoutPlanListMessage(List<WorkoutPlan> value) : base(value)
        {
        }
    }
}
