# Parent class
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

# Child class that inherits from Animal
class Dog < Animal
  def initialize(name, breed)
    super(name)  # Call parent's initialize method
    @breed = breed
  end

  # Method overriding - child class provides its own implementation
  def speak
    "#{@name} barks loudly!"
  end

  # Method that only exists in the child class
  def fetch
    "#{@name} fetches the ball"
  end
end

# Another child class to demonstrate inheritance
class Cat < Animal
  # Method overriding with different behavior
  def speak
    "#{@name} meows softly"
  end
end

# Example usage
dog = Dog.new("Buddy", "Golden Retriever")
cat = Cat.new("Whiskers")

puts dog.speak    # Output: Buddy barks loudly!
puts cat.speak    # Output: Whiskers meows softly
puts dog.move     # Output: Buddy is moving (inherited from Animal)
puts dog.fetch    # Output: Buddy fetches the ball (unique to Dog)