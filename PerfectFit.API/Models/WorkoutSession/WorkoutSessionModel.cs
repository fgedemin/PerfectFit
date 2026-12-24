using System;
using System.Collections.Generic;
using System.Linq;
using System.Text.Json.Serialization;
using System.Threading.Tasks;

namespace PerfectFit.API.Models.WorkoutSession
{
    public class WorkoutSessionModel
    {
        public List<WorkoutSessionDetailModel> Details { get; set; }
    }
}
