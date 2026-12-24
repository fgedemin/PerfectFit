using Microsoft.Toolkit.Mvvm.Messaging.Messages;
using PerfectFit.UI.Models.Responses.Accounts;
using System;
using System.Collections.Generic;
using System.Text;

namespace PerfectFit.UI.Messages
{
    public class AnthropometryMessage : ValueChangedMessage<List<Anthropometry>>
    {
        public AnthropometryMessage(List<Anthropometry> value) : base(value)
        {
        }
    }
}
