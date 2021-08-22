using Ardalis.GuardClauses;
using PerfectFit.Domain.Common;
using PerfectFit.Domain.Entities.Accounts;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.Domain.Entities.Ratings
{
    public abstract class Rating : Entity
    {
        private int _value;

        public Guid AccountID { get; private set; }
        public int Value
        {
            get => _value;
            set => _value = Guard.Against.OutOfRange(value, nameof(Value), 0, 5, "Invalid Rating Value!");
        }

        protected Rating() { }
        protected Rating(Guid accountID, int value)
        {
            AccountID = accountID;
            Value = value;
        }
    }
}
