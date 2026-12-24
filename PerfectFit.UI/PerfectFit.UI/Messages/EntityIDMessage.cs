using Microsoft.Toolkit.Mvvm.Messaging.Messages;
using System;
using System.Collections.Generic;
using System.Text;

namespace PerfectFit.UI.Messages
{
    public class EntityIDMessage : ValueChangedMessage<Guid?>
    {
        public EntityIDMessage(Guid? value) : base(value)
        {

        }
    }
}
