using Microsoft.AspNetCore.Mvc;
using System;
using System.Collections.Generic;
using System.Linq;

namespace WebAPI.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class SampleController : ControllerBase
    {
        private static readonly List<string> SampleData = new List<string>
        {
            "Item 1",
            "Item 2",
            "Item 3"
        };

        // GET: api/sample
        [HttpGet]
        public ActionResult<IEnumerable<string>> Get()
        {
            return Ok(SampleData);
        }

        // GET: api/sample/5
        [HttpGet("{id}")]
        public ActionResult<string> Get(int id)
        {
            if (id < 0 || id >= SampleData.Count)
            {
                return NotFound();
            }

            return Ok(SampleData[id]);
        }

        // POST: api/sample
        [HttpPost]
        public ActionResult<string> Post([FromBody] string value)
        {
            if (string.IsNullOrEmpty(value))
            {
                return BadRequest("Value cannot be null or empty");
            }

            SampleData.Add(value);
            return CreatedAtAction(nameof(Get), new { id = SampleData.Count - 1 }, value);
        }

        // PUT: api/sample/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] string value)
        {
            if (id < 0 || id >= SampleData.Count)
            {
                return NotFound();
            }

            if (string.IsNullOrEmpty(value))
            {
                return BadRequest("Value cannot be null or empty");
            }

            SampleData[id] = value;
            return Ok($"Item at index {id} updated successfully");
        }

        // DELETE: api/sample/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id < 0 || id >= SampleData.Count)
            {
                return NotFound();
            }

            SampleData.RemoveAt(id);
            return Ok($"Item at index {id} deleted successfully");
        }
    }
}