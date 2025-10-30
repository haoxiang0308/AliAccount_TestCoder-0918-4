# Ruby class with inheritance and method overriding

class Animal
  def initialize(name)
    @name = name
  end

  def speak
    "#{@name} makes a sound"
  end

  def move
    "#{@name} is moving"
  end
end

class Dog < Animal
  def initialize(name, breed)
    super(name)  # Call the parent class constructor
    @breed = breed
  end

  # Method overriding - this method exists in the parent class but we're providing a different implementation
  def speak
    "#{@name} barks loudly!"
  end

  # This method is only in the child class
  def fetch
    "#{@name} fetches the ball"
  end
end

class Cat < Animal
  def initialize(name, color)
    super(name)  # Call the parent class constructor
    @color = color
  end

  # Method overriding - different implementation from parent class
  def speak
    "#{@name} meows softly"
  end

  # This method is only in the child class
  def climb
    "#{@name} climbs the tree"
  end
end

# Example usage:
puts "=== Animal Example ==="
generic_animal = Animal.new("Generic Animal")
puts generic_animal.speak
puts generic_animal.move

puts "\n=== Dog Example ==="
dog = Dog.new("Buddy", "Golden Retriever")
puts dog.speak      # This calls the overridden method in Dog class
puts dog.move       # This calls the method from the parent Animal class
puts dog.fetch      # This calls the method specific to Dog class

puts "\n=== Cat Example ==="
cat = Cat.new("Whiskers", "Orange")
puts cat.speak      # This calls the overridden method in Cat class
puts cat.move       # This calls the method from the parent Animal class
puts cat.climb      # This calls the method specific to Cat class