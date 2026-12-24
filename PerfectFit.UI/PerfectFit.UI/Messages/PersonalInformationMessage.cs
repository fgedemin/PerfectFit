using Microsoft.Toolkit.Mvvm.Messaging.Messages;
using PerfectFit.UI.Models.Responses.Accounts;
using System;
using System.Collections.Generic;
using System.Text;

namespace PerfectFit.UI.Messages
{
    public class PersonalInformationMessage : ValueChangedMessage<PersonalInformation>
    {
        public PersonalInformationMessage(PersonalInformation personalInformation) : base(personalInformation)
        {

        }
    }
}
