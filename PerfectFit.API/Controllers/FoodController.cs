using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using PerfectFit.Persistence;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading;
using System.Threading.Tasks;

namespace PerfectFit.API.Controllers
{
    [Route("[controller]")]
    [ApiController]
    [Authorize]
    public class FoodController : ControllerBase
    {
        private readonly IDbContextFactory<PerfectFitContext> contextFactory;

        public FoodController(IDbContextFactory<PerfectFitContext> contextFactory)
        {
            this.contextFactory = contextFactory;
        }

        [HttpGet]
        public async Task<IActionResult> GetAllFoodsAsync(CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            var list = await context.Foods.ToListAsync(cancellationToken: cancellationToken);

            return Ok(list);
        }

        [HttpGet("{foodID}")]
        public async Task<IActionResult> GetFoodByIDAsync(Guid foodID, CancellationToken cancellationToken = default)
        {
            using var context = contextFactory.CreateDbContext();

            var food = await context.Foods.FirstOrDefaultAsync(e => e.ID == foodID, cancellationToken);

            return food != null ? Ok(food) : BadRequest();
        }
    }
}
