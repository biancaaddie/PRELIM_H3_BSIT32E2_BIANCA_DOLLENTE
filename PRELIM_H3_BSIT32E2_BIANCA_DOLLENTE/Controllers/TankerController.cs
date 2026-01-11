using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using PRELIM_H3_BSIT32E2_BIANCA_DOLLENTE.Models;

namespace PRELIM_H3_BSIT32E2_BIANCA_DOLLENTE.Models
{
    [Route("api/[controller]")]
    [ApiController]
    public class TankerController : ControllerBase
    {
        private readonly AppDbContext _context;

        public TankerController(AppDbContext context)
        {
            _context = context;
        }

        // GET: api/tanker
        [HttpGet]
        public async Task<IActionResult> GetTankers()
        {
            var tankers = await _context.Tankers
                .Include(t => t.Compartments)
                .Select(t => new
                {
                    t.TankerId,
                    t.PlateNumber,
                    Capacity = t.Compartments.Sum(c => c.CapacityLiters) + " L",
                    Compartments = t.Compartments
                        .OrderBy(c => c.CompartmentCode)
                        .Select(c => new
                        {
                            c.CompartmentId,
                            c.CompartmentCode,
                            Capacity = c.CapacityLiters + "L"
                        }),
                    t.Status
                })
                .ToListAsync();

            return Ok(tankers);
        }

        // GET: api/tanker/5
        [HttpGet("{id}")]
        public async Task<IActionResult> GetTanker(int id)
        {
            var tanker = await _context.Tankers
                .Include(t => t.Compartments)
                .Where(t => t.TankerId == id)
                .Select(t => new
                {
                    t.TankerId,
                    t.PlateNumber,
                    Capacity = t.Compartments.Sum(c => c.CapacityLiters) + " L",
                    Compartments = t.Compartments
                        .OrderBy(c => c.CompartmentCode)
                        .Select(c => new
                        {
                            c.CompartmentId,
                            c.CompartmentCode,
                            Capacity = c.CapacityLiters + "L"
                        }),
                    t.Status
                })
                .FirstOrDefaultAsync();

            if (tanker == null)
                return NotFound();

            return Ok(tanker);
        }

        // POST: api/tanker
        [HttpPost]
        public async Task<IActionResult> CreateTanker([FromBody] Tanker tanker)
        {
            if (tanker == null)
                return BadRequest();

            _context.Tankers.Add(tanker);
            await _context.SaveChangesAsync();

            return CreatedAtAction(nameof(GetTanker), new { id = tanker.TankerId }, tanker);
        }

        // PUT: api/tanker/5
        [HttpPut("{id}")]
        public async Task<IActionResult> UpdateTanker(int id, [FromBody] Tanker tanker)
        {
            if (id != tanker.TankerId)
                return BadRequest();

            var existingTanker = await _context.Tankers
                .Include(t => t.Compartments)
                .FirstOrDefaultAsync(t => t.TankerId == id);

            if (existingTanker == null)
                return NotFound();

            // Update main fields
            existingTanker.PlateNumber = tanker.PlateNumber;
            existingTanker.Status = tanker.Status;

            // Update compartments
            if (tanker.Compartments != null)
            {
                // Remove old compartments not in the new list
                var toRemove = existingTanker.Compartments
                    .Where(c => !tanker.Compartments.Any(nc => nc.CompartmentId == c.CompartmentId))
                    .ToList();
                _context.Compartments.RemoveRange(toRemove);

                // Add or update compartments
                foreach (var comp in tanker.Compartments)
                {
                    var existingComp = existingTanker.Compartments
                        .FirstOrDefault(c => c.CompartmentId == comp.CompartmentId);

                    if (existingComp != null)
                    {
                        // Update existing
                        existingComp.CompartmentCode = comp.CompartmentCode;
                        existingComp.CapacityLiters = comp.CapacityLiters;
                    }
                    else
                    {
                        // Add new
                        existingTanker.Compartments.Add(new Compartment
                        {
                            CompartmentCode = comp.CompartmentCode,
                            CapacityLiters = comp.CapacityLiters
                        });
                    }
                }
            }

            await _context.SaveChangesAsync();
            return NoContent();
        }

        // DELETE: api/tanker/5
        [HttpDelete("{id}")]
        public async Task<IActionResult> DeleteTanker(int id)
        {
            var tanker = await _context.Tankers
                .Include(t => t.Compartments)
                .FirstOrDefaultAsync(t => t.TankerId == id);

            if (tanker == null)
                return NotFound();

            _context.Compartments.RemoveRange(tanker.Compartments);
            _context.Tankers.Remove(tanker);

            await _context.SaveChangesAsync();
            return NoContent();
        }
    }
}
