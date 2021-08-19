using System;

namespace PerfectFit.Domain.Common
{
    public abstract class Entity
    {
        public Guid ID { get; private protected set; }

        public override bool Equals(object obj)
        {
            if (obj is not Entity entity)
                return false;

            if (ReferenceEquals(this, entity))
                return true;

            if (GetType() != entity.GetType())
                return false;

            if (ID == default || entity.ID == default)
                return false;

            return ID == entity.ID;
        }

        public override int GetHashCode()
        {
            return (GetType().ToString() + ID).GetHashCode();
        }

        public static bool operator ==(Entity left, Entity right)
        {
            if (left is null && right is null)
                return true;

            if (left is null || right is null)
                return false;

            return left.Equals(right);
        }

        public static bool operator !=(Entity left, Entity right)
        {
            return !(left == right);
        }
    }
}
