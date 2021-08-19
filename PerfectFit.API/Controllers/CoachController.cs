using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;

namespace PerfectFit.API.Controllers
{
    [Authorize]
    [ApiController]
    [Route("[controller]")]
    public class CoachController : ControllerBase
    {
    }
}
