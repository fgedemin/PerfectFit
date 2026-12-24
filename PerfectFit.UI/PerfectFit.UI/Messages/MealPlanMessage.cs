using Microsoft.Toolkit.Mvvm.Messaging.Messages;
using PerfectFit.UI.Models.Responses.MealPlans;
using System;
using System.Collections.Generic;
using System.Text;

namespace PerfectFit.UI.Messages
{
    public class MealPlanMessage : ValueChangedMessage<MealPlan>
    {
        public MealPlanMessage(MealPlan value) : base(value)
        {
        }
    }
}
