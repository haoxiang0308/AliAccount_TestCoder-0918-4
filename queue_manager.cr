class QueueManager(T)
  def initialize
    @queue = [] of T
  end

  def enqueue(element : T)
    @queue.push(element)
  end

  def dequeue : T?
    @queue.shift
  end

  def empty? : Bool
    @queue.empty?
  end

  def size : Int32
    @queue.size
  end

  def peek : T?
    @queue.first?
  end

  def to_s
    @queue.to_s
  end
end

# Example usage
queue = QueueManager(Int32).new

queue.enqueue(1)
queue.enqueue(2)
queue.enqueue(3)

puts "Queue: #{queue}"
puts "Size: #{queue.size}"
puts "Peek: #{queue.peek}"
puts "Dequeue: #{queue.dequeue}"
puts "Queue after dequeue: #{queue}"
puts "Empty? #{queue.empty?}"