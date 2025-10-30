# Crystal Shards Package Manager Example
#
# This file demonstrates how to work with Crystal's package manager, Shards.
# Shards is Crystal's dependency manager that allows you to manage external libraries.
#
# Common Shards commands:
# - shards init: Initialize a new project with a shard.yml file
# - shards install: Install dependencies listed in shard.yml
# - shards update: Update dependencies to their latest versions
# - shards build: Build the project after installing dependencies

puts "Crystal Shards Package Manager Demo"
puts "===================================="
puts ""
puts "Shards is Crystal's package manager that uses a 'shard.yml' file"
puts "to define project dependencies, similar to how 'package.json' works in Node.js"
puts "or 'Gemfile' works in Ruby."
puts ""
puts "Example shard.yml content:"
puts "```yaml"
puts "name: my_app"
puts "version: 0.1.0"
puts ""
puts "dependencies:"
puts "  http_client:"
puts "    github: crystal-lang/http_client"
puts "  json:"
puts "    github: crystal-lang/json"
puts ""
puts "targets:"
puts "  my_app:"
puts "    main: src/main.cr"
puts "```"
puts ""
puts "After creating a shard.yml file, run 'shards install' to install dependencies."
puts "Then you can require and use those libraries in your Crystal code."
puts ""
puts "This file was randomly named LWYLYOVG.cr as part of the demonstration."

# Example of how you might use a shard (though we're not installing dependencies here)
# require "some_shard"  # This would be uncommented if we had an actual shard installed

puts ""
puts "Demo completed successfully!"