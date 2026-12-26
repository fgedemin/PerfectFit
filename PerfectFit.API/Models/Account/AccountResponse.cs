using PerfectFit.Domain.Entities.Accounts;
using PerfectFit.Domain.Entities.Shared;
using System;
using System.Collections.Generic;

namespace PerfectFit.API.Models.Account
{
    public sealed class AccountResponse
    {
        public Guid ID { get; init; }
        public string EmailAddress { get; init; }
        public PersonalInformation PersonalInformation { get; init; }
        public IReadOnlyCollection<Anthropometry> Anthropometries { get; init; }

        public static AccountResponse FromAccount(PerfectFit.Domain.Entities.Accounts.Account account)
        {
            return new AccountResponse
            {
                ID = account.ID,
                EmailAddress = account.EmailAddress,
                PersonalInformation = account.PersonalInformation,
                Anthropometries = account.Anthropometries
            };
        }
    }
}
