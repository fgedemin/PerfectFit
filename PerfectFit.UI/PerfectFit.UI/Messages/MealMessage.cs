using Microsoft.Toolkit.Mvvm.Messaging.Messages;
using PerfectFit.UI.Models.Responses.MealPlans;
using System;
using System.Collections.Generic;
using System.Text;

namespace PerfectFit.UI.Messages
{
    public class MealMessage : ValueChangedMessage<Meal>
    {
        public MealMessage(Meal value) : base(value)
        {
        }
    }
}
