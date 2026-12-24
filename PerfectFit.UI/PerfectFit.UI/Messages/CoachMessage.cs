using Microsoft.Toolkit.Mvvm.Messaging.Messages;
using PerfectFit.UI.Models.Responses.Coaches;
using System;
using System.Collections.Generic;
using System.Text;

namespace PerfectFit.UI.Messages
{
    public class CoachMessage : ValueChangedMessage<Coach>
    {
        public CoachMessage(Coach value) : base(value)
        {
        }
    }
}
