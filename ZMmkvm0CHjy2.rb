# Ruby class with inheritance and method overriding - Random filename

class Vehicle
  def initialize(brand, model)
    @brand = brand
    @model = model
  end

  def start
    "#{@brand} #{@model} is starting"
  end

  def info
    "Vehicle: #{@brand} #{@model}"
  end
end

class Car < Vehicle
  def initialize(brand, model, doors)
    super(brand, model)  # Call the parent class constructor
    @doors = doors
  end

  # Method overriding - this method exists in the parent class but we're providing a different implementation
  def start
    "#{@brand} #{@model} with #{@doors} doors is starting with a roar!"
  end

  # This method is only in the child class
  def honk
    "#{@brand} #{@model} goes beep beep!"
  end
end

class Motorcycle < Vehicle
  def initialize(brand, model, engine_size)
    super(brand, model)  # Call the parent class constructor
    @engine_size = engine_size
  end

  # Method overriding - different implementation from parent class
  def start
    "#{@brand} #{@model} with #{@engine_size}cc engine roars to life!"
  end

  # This method is only in the child class
  def wheelie
    "#{@brand} #{@model} pops a wheelie!"
  end
end

# Example usage:
puts "=== Vehicle Example ==="
generic_vehicle = Vehicle.new("Generic", "Vehicle")
puts generic_vehicle.start
puts generic_vehicle.info

puts "\n=== Car Example ==="
car = Car.new("Toyota", "Camry", 4)
puts car.start      # This calls the overridden method in Car class
puts car.info       # This calls the method from the parent Vehicle class
puts car.honk       # This calls the method specific to Car class

puts "\n=== Motorcycle Example ==="
motorcycle = Motorcycle.new("Yamaha", "R1", 998)
puts motorcycle.start    # This calls the overridden method in Motorcycle class
puts motorcycle.info     # This calls the method from the parent Vehicle class
puts motorcycle.wheelie  # This calls the method specific to Motorcycle class