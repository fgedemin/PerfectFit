using System;
using System.Collections.Generic;
using System.Text;
using System.Text.Json.Serialization;

namespace PerfectFit.UI.Models.Responses.Accounts
{
    public class Account
    {
        [JsonPropertyName("anthropometries")]
        public List<Anthropometry> Anthropometries { get; set; }

        [JsonPropertyName("personalInformation")]
        public PersonalInformation PersonalInformation { get; set; }

        public static Account Default
            => new Account
            {
                PersonalInformation = new PersonalInformation(),
                Anthropometries = new List<Anthropometry>()
            };
    }
}
