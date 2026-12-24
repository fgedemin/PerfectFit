using PerfectFit.Domain.Common;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace PerfectFit.Domain.Entities.Workouts
{
    public class Workout : Entity
    {
        public string Name { get; private set; }
        public string? GifURL { get; private set; }

        private Workout() { }
    }
}
