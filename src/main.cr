require "http_client"
require "json"

# Example Crystal code that uses external shards
class APIClient
  def self.fetch_data(url : String)
    client = HTTPClient.new
    response = client.get(url)
    response.body
  rescue ex
    puts "Error fetching data: #{ex.message}"
    nil
  ensure
    client&.close
  end

  def self.parse_json(json_string : String?)
    return nil unless json_string
    JSON.parse(json_string)
  end
end

# Example usage
puts "Crystal application using external shards"
puts "Fetching data from JSONPlaceholder API..."

if data = APIClient.fetch_data("https://jsonplaceholder.typicode.com/posts/1")
  parsed_data = APIClient.parse_json(data)
  puts "Fetched data: #{parsed_data}"
else
  puts "Failed to fetch data"
end

puts "Application completed successfully"