class Crystal
  def initialize
    @queue = [] of Object
  end

  def enqueue(item)
    @queue << item
  end

  def dequeue
    if @queue.empty?
      raise "Queue is empty"
    else
      @queue.shift
    end
  end

  def peek
    if @queue.empty?
      raise "Queue is empty"
    else
      @queue.first
    end
  end

  def empty?
    @queue.empty?
  end

  def size
    @queue.size
  end

  def clear
    @queue.clear
  end

  def to_a
    @queue.clone
  end
end

# Example usage:
# queue = Crystal.new
# queue.enqueue(1)
# queue.enqueue(2)
# queue.enqueue(3)
# puts queue.dequeue # => 1
# puts queue.peek    # => 2
# puts queue.size    # => 2