using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController : ControllerBase
    {
        private readonly ILogger<RandomController> _logger;

        public RandomController(ILogger<RandomController> logger)
        {
            _logger = logger;
        }

        // GET: api/random
        [HttpGet]
        public IActionResult Get()
        {
            var randomValue = new { 
                Id = new Random().Next(1, 100), 
                Value = Guid.NewGuid().ToString() 
            };
            
            _logger.LogInformation("Random value generated: {Id}", randomValue.Id);
            return Ok(randomValue);
        }

        // GET: api/random/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            var randomValue = new { 
                Id = id, 
                Value = $"Random value for ID: {id}" 
            };
            
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }
            
            return Ok(randomValue);
        }

        // POST: api/random
        [HttpPost]
        public IActionResult Post([FromBody] RandomInputModel input)
        {
            if (input == null)
            {
                return BadRequest("Input cannot be null");
            }

            var result = new { 
                Id = new Random().Next(1, 100), 
                InputValue = input.Value,
                ProcessedAt = DateTime.UtcNow
            };

            return CreatedAtAction(nameof(Get), new { id = result.Id }, result);
        }

        // PUT: api/random/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] RandomInputModel input)
        {
            if (input == null || id <= 0)
            {
                return BadRequest("Invalid input or ID");
            }

            var result = new { 
                Id = id, 
                Value = $"Updated with: {input.Value}",
                UpdatedAt = DateTime.UtcNow
            };

            return Ok(result);
        }

        // DELETE: api/random/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            var result = new { 
                Id = id, 
                Deleted = true,
                DeletedAt = DateTime.UtcNow
            };

            _logger.LogInformation("Random value with ID {Id} was deleted", id);
            return Ok(result);
        }
    }

    public class RandomInputModel
    {
        public string? Value { get; set; }
        public int Number { get; set; }
    }
}