using Microsoft.Toolkit.Mvvm.Messaging.Messages;
using PerfectFit.UI.Models.Responses.WorkoutPlans;
using System;
using System.Collections.Generic;
using System.Text;

namespace PerfectFit.UI.Messages
{
    public class WorkoutPlanMessage : ValueChangedMessage<WorkoutPlan>
    {
        public WorkoutPlanMessage(WorkoutPlan value) : base(value)
        {
        }
    }
}
