using Microsoft.Toolkit.Mvvm.Messaging.Messages;
using PerfectFit.UI.Models.Responses.MealPlans;
using System;
using System.Collections.Generic;
using System.Text;

namespace PerfectFit.UI.Messages
{
    public class MealPlanListMessage : ValueChangedMessage<List<MealPlan>>
    {
        public MealPlanListMessage(List<MealPlan> value) : base(value)
        {
        }
    }
}
