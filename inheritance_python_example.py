# Parent class
class Animal:
    def __init__(self, name):
        self.name = name

    def speak(self):
        return f"{self.name} makes a sound"

    def move(self):
        return f"{self.name} is moving"

# Child class that inherits from Animal
class Dog(Animal):
    def __init__(self, name, breed):
        super().__init__(name)  # Call parent's __init__ method
        self.breed = breed

    # Method overriding - child class provides its own implementation
    def speak(self):
        return f"{self.name} barks loudly!"

    # Method that only exists in the child class
    def fetch(self):
        return f"{self.name} fetches the ball"

# Another child class to demonstrate inheritance
class Cat(Animal):
    # Method overriding with different behavior
    def speak(self):
        return f"{self.name} meows softly"

# Example usage
dog = Dog("Buddy", "Golden Retriever")
cat = Cat("Whiskers")

print(dog.speak())    # Output: Buddy barks loudly!
print(cat.speak())    # Output: Whiskers meows softly
print(dog.move())     # Output: Buddy is moving (inherited from Animal)
print(dog.fetch())    # Output: Buddy fetches the ball (unique to Dog)