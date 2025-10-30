using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class cc6d7f021cd651d6Controller : ControllerBase
    {
        private readonly ILogger<cc6d7f021cd651d6Controller> _logger;

        public cc6d7f021cd651d6Controller(ILogger<cc6d7f021cd651d6Controller> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var randomValue = new { 
                Id = new Random().Next(1, 100), 
                Name = $"Random Item {new Random().Next(1, 1000)}",
                Timestamp = DateTime.UtcNow 
            };
            return Ok(randomValue);
        }

        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive integer.");
            }

            var randomValue = new { 
                Id = id, 
                Name = $"Random Item {id}",
                Value = new Random().NextDouble(),
                Timestamp = DateTime.UtcNow 
            };
            return Ok(randomValue);
        }

        [HttpPost]
        public IActionResult Post([FromBody] object data)
        {
            if (data == null)
            {
                return BadRequest("Data cannot be null.");
            }

            // Simulate processing the data
            var result = new { 
                Success = true, 
                Message = "Data processed successfully",
                ProcessedAt = DateTime.UtcNow 
            };
            return Ok(result);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object data)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive integer.");
            }

            if (data == null)
            {
                return BadRequest("Data cannot be null.");
            }

            var result = new { 
                Id = id,
                Success = true, 
                Message = $"Item {id} updated successfully",
                UpdatedAt = DateTime.UtcNow 
            };
            return Ok(result);
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive integer.");
            }

            var result = new { 
                Id = id,
                Success = true, 
                Message = $"Item {id} deleted successfully",
                DeletedAt = DateTime.UtcNow 
            };
            return Ok(result);
        }
    }
}