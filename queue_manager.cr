# A Crystal class for managing a queue
class QueueManager(T)
  def initialize
    @queue = Array(T).new
  end

  # Add an element to the back of the queue
  def enqueue(element : T)
    @queue << element
  end

  # Remove and return the front element of the queue
  def dequeue : T?
    @queue.empty? ? nil : @queue.shift
  end

  # Return the front element without removing it
  def peek : T?
    @queue.first?
  end

  # Check if the queue is empty
  def empty? : Bool
    @queue.empty?
  end

  # Get the size of the queue
  def size : Int32
    @queue.size
  end

  # Clear the queue
  def clear : Nil
    @queue.clear
  end

  # String representation of the queue
  def to_s : String
    @queue.to_s
  end
end

# Example usage
queue = QueueManager(String).new
queue.enqueue("First")
queue.enqueue("Second")
queue.enqueue("Third")

puts "Queue size: #{queue.size}"
puts "Front element: #{queue.peek}"
puts "Dequeued: #{queue.dequeue}"
puts "Queue after dequeue: #{queue.to_s}"