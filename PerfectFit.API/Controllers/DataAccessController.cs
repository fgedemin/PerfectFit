using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using PerfectFit.API.Models;
using PerfectFit.Persistence;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Security.Claims;
using System.Threading.Tasks;

namespace PerfectFit.API.Controllers
{
    [Authorize]
    [ApiController]
    public abstract class DataAccessController : ControllerBase
    {
        protected readonly IDbContextFactory<PerfectFitContext> contextFactory;

        protected DataAccessController(IDbContextFactory<PerfectFitContext> contextFactory)
        {
            this.contextFactory = contextFactory;
        }

        protected Guid AccountID
            => new(HttpContext.User.FindFirstValue("AccountID"));
    }
}
