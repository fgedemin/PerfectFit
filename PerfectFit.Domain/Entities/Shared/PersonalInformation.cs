using Ardalis.GuardClauses;
using PerfectFit.Domain.Common;
using PerfectFit.Domain.Extensions;
using System;
using System.Collections.Generic;

namespace PerfectFit.Domain.Entities.Shared
{
    public class PersonalInformation : Value<PersonalInformation>
    {
        public string FullName { get; }
        public char Gender { get; }
        public DateTime BirthDate { get; }

        private PersonalInformation() { }
        internal PersonalInformation(string fullName, char gender, DateTime birthDate)
        {
            FullName = Guard.Against.NullOrWhiteSpace(fullName.Trim(), nameof(FullName));
            Gender = Guard.Against.InvalidGender(gender, nameof(Gender));
            BirthDate = Guard.Against.LessThanDateToday(birthDate, nameof(BirthDate));
        }

        protected override IEnumerable<object> GetEqualityComponents()
        {
            yield return FullName;
            yield return Gender;
            yield return BirthDate;
        }

        public static implicit operator PersonalInformation((string fullName, char gender, DateTime birthDate) value)
            => new(value.fullName, value.gender, value.birthDate);
    }
}
