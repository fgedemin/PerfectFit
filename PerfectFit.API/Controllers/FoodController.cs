using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using PerfectFit.API.Extensions;
using PerfectFit.API.Helpers;
using PerfectFit.API.Models;
using PerfectFit.Persistence;
using System.Linq;
using System.Threading;
using System.Threading.Tasks;

namespace PerfectFit.API.Controllers
{
    [Route("[controller]")]
    [ApiController]
    [Authorize]
    public class FoodController : DataAccessController
    {
        public FoodController(IDbContextFactory<PerfectFitContext> contextFactory)
            : base(contextFactory) { }

        [HttpGet]
        public async Task<IActionResult> GetAllFoodsAsync(string search, CancellationToken cancellationToken = default)
        {
            search = search?.Trim();

            using var context = contextFactory.CreateDbContext();

            var query = context.Foods.AsQueryable();
            
            if (!string.IsNullOrWhiteSpace(search))
            {
                query = query.Where(Predicates.SearchFood(search));
            }

            var list = await query.ToListAsync(cancellationToken);

            if (!list.Any())
                return NoContent();

            return Ok(list);
        }
    }
}
