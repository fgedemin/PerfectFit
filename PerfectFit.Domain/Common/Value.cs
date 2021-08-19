using System;
using System.Collections.Generic;
using System.Linq;

namespace PerfectFit.Domain.Common
{
    public abstract class Value<T>
        where T : Value<T>
    {
        protected abstract IEnumerable<object> GetEqualityComponents();

        public override bool Equals(object obj)
        {
            return (obj is T value) && GetEqualityComponents()
                .SequenceEqual(value.GetEqualityComponents());
        }

        public override int GetHashCode()
        {
            const int unit = 1;
            const int prime = 23;

            return GetEqualityComponents()
                .Aggregate(unit, (current, obj) =>
                current * prime + (obj?.GetHashCode() ?? default));
        }

        public static bool operator ==(Value<T> left, Value<T> right)
        {
            if (left is null && right is null)
                return true;

            if (left is null || right is null)
                return false;

            return left.Equals(right);
        }

        public static bool operator !=(Value<T> left, Value<T> right)
        {
            return !(left == right);
        }
    }
}
