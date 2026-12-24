using System;
using System.Collections.Generic;
using System.Linq;
using System.Text.Json.Serialization;
using System.Threading.Tasks;

namespace PerfectFit.API.Models.WorkoutSession
{
    public class WorkoutSessionDetailModel
    {
        public Guid WorkoutRoutineID { get; set; }

        public int Duration { get; set; }
    }
}
