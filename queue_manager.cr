# Crystal class to manage a queue
class Crystal
  @queue : Array(String | Int32 | Float64 | Bool)

  def initialize
    @queue = [] of String | Int32 | Float64 | Bool
  end

  # Add an item to the end of the queue
  def enqueue(item)
    @queue << item
  end

  # Remove and return the first item from the queue
  def dequeue
    if @queue.empty?
      raise "Queue is empty"
    else
      @queue.shift
    end
  end

  # Return the first item without removing it
  def peek
    if @queue.empty?
      raise "Queue is empty"
    else
      @queue.first
    end
  end

  # Check if the queue is empty
  def empty?
    @queue.empty?
  end

  # Return the size of the queue
  def size
    @queue.size
  end

  # Display all items in the queue
  def display
    @queue
  end

  # Clear the queue
  def clear
    @queue.clear
  end
end

# Example usage:
# queue = Crystal.new
# queue.enqueue("first")
# queue.enqueue("second")
# puts queue.dequeue # => "first"
# puts queue.size    # => 1