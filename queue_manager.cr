# Crystal class for managing a queue
class Crystal
  def initialize
    @queue = [] of Int32 | String | Float64 # Can store different types of values
  end

  # Add an item to the end of the queue
  def enqueue(item)
    @queue << item
    puts "Added #{item} to queue"
  end

  # Remove and return the first item from the queue
  def dequeue
    if @queue.empty?
      puts "Queue is empty"
      return nil
    else
      item = @queue.first
      @queue.delete_at(0)
      puts "Removed #{item} from queue"
      return item
    end
  end

  # Check the first item without removing it
  def peek
    if @queue.empty?
      puts "Queue is empty"
      return nil
    else
      return @queue.first
    end
  end

  # Check if the queue is empty
  def empty?
    return @queue.empty?
  end

  # Get the size of the queue
  def size
    return @queue.size
  end

  # Display all items in the queue
  def display
    if @queue.empty?
      puts "Queue is empty"
    else
      puts "Queue contents: #{@queue.join(' -> ')}"
    end
  end
end

# Example usage
queue_manager = Crystal.new
queue_manager.enqueue(10)
queue_manager.enqueue(20)
queue_manager.enqueue("Hello")
queue_manager.display
queue_manager.dequeue
queue_manager.display