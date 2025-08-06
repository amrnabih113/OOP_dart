// class is a mimicry of an object in real life
class Person {

  // properties
  String name;
  int age;

  // constructor => used for initialization of properties

  // Deafult constructor
  Person(this.name, this.age);

  // named constructor
  Person.young(this.name) : age = 18;
  Person.old(this.name) : age = 50;

  // redirecting constructor
  Person.adult(String name) : this(name, 20);

  // factory constructors

  //methods
  void info() {
    print("$name is $age years old");
  }

  // encapsulation
  // we use encapsulation to hide data and exposes controlled access (setters and getters)
  // we hide data using private properties
  // we use setters and getters to access private properties
  // private properties are prefixed with underscore (_)
  double _salary = 1000.0;
  //getter
  double get salary => _salary;
  //setter
  // we use setters to validate data and control it
  set salary(double value) {
    if (value > 0) {
      _salary = value;
    } else {
      _salary = 0;
    }
  }
}

//----------------------------------------------------------------------------------------//

//inheritance
// a class inherits properties and methods from another class
// the parent class is called base class or super class and the child class is called sub class or derived class
// we use extends keyword to inherit properties and methods from another class

//parent class
class Animal {
// properties
  String name;
// constructor
  Animal(this.name);
// methods
  void MakeSound() {
    print("Animal makes sound");
  }
}

//child class
class Dog extends Animal {
  String breed;

  // constructor
  Dog(
    this.breed,
    super.name,
  );

  //overrideing methods means that we can change the behaviour of the parent class
  @override
  void MakeSound() {
    print("Dog barks");
  }
}

//----------------------------------------------------------------------------------------//

// polymorphism (Method Overriding & Abstract Classes)
// polymorphism means that a single entity can take multiple forms
// or in another words we can have more than one implementation of the same abstract class
// Abstract classes can’t be instantiated directly
// abstract class
abstract class Shape {
  void draw();
}

//implementing abstract class
class Rectangle extends Shape {
  @override
  void draw() {
    print("Drawing a rectangle");
  }
}

class Circle extends Shape {
  @override
  void draw() {
    print("Drawing a circle");
  }
}

// when used in main function
// void main() {
//   Shape c1 = Shape(); XXX   // wrong because abstract class can't be instantiated
//   Rectangle r1 = Rectangle(); // right because Rectangle is a subclass of Shape
//   Shape c2 = Circle();     // right because Circle is a subclass of Shape
// }

//----------------------------------------------------------------------------------------//

// multiple inheritance
// dart does not support multiple inheritance
// we can use mixins to achieve multiple inheritance

// ! mixin
// * Used to share code between multiple classes without using inheritance.
// * Can be used to combine behaviors from different classes.
// * Can override existing methods if needed.
// * Cannot be initialized on their own (mixin cannot have a constructor).
// * Can access private members of the class if they are in the same library.

mixin swimmeable {
  String _cake = "swimmeable";

  String get name => _cake;
  set name(String value) {
    _cake = value;
  }
  void swim() {
    print("swimming");
  }
}

mixin diveable {
  void dive() {
    print("dive");
  }
}

// we use with keyword to use mixin
class Fish extends Animal with swimmeable, diveable {
  Fish(super.name);
  
  @override
  void swim() {
    print("fish is swimming");
  }
}

// restriction mixins on class
// we use on keyword to restrict mixin on class
// makesound mixin can only be used by classes extending Animal 
mixin makesound on Animal {
  void MakeSound() {
    print("Animal makes sound");
  }
}

//----------------------------------------------------------------------------------------//

// class can implement multiple interfaces
// we use implements keyword to implement interface
// Unlike inheritance, implements forces all methods to be overridden.
// interface
abstract class Flyable {
  void fly();
}

abstract class walkable {
  void walk();
}

class Bird implements Flyable, walkable {
  @override
  void fly() {
    print("bird is flying");
  }

  @override
  void walk() {
    print("bird is walking");
  }
}

// extensions
// Use Case: When you want to add extra functionality to existing classes like String, List, etc., without modifying them.
extension Run on Animal {
  void run() {
    print("$name is running");
  }
}

//----------------------------------------------------------------------------------------//

// static properties and methods
// static properties are properties that are shared by all instances of a class
// static methods are methods that are shared by all instances of a class
// we use static keyword to declare static properties and methods
// we call static properties and methods using class name
// Static members don't require object instantiation.

class Calculator {
  static double pi = 3.14;

  static double square(double num) => num * num; // Static method
}

//----------------------------------------------------------------------------------------//

// factory constructors
// factory constructors are used to create objects in a controlled way

// factory constructors are special constructors that don't create an object every time they are called
// factory constructors can return an existing object if it has already been created
// instead of creating a new one every time it is called

// factory constructors are used to implement the singleton pattern , the flyweight pattern , the prototype pattern

// factory constructors can be used to cache objects

// factory constructors can be used to create objects in a lazy way ,thread safe way ,context safe way, secure way

// factory constructors can be used to create objects in a way that is compatible with other programming languages

class Car {
  String brand;

  // Normal Constructor
  Car(this.brand);

  // Factory Constructor
  factory Car.checkcar(String brand) {
    if (brand == "Tesla") {
      return ElectricCar();
    }
    return Car(brand);
  }
}

class ElectricCar extends Car {
  ElectricCar() : super("Tesla");
}

// singleton pattern factory constructor
class Database {
  static Database? _instance;

  //privite constructor
  Database._();

  // factory constructor
  factory Database() => _instance ??= Database._();
}

// ✔ Database() always returns the same instance, preventing multiple connections.

// factory constructor can be used to cache objects
// factory constructor can return an existing object if it has already been created
// instead of creating a new one every time it is called
class ColorPalette {
  static final Map<String, ColorPalette> _cache = {};

  final String color;

  // private constructor
  ColorPalette._(this.color);

  // factory constructor
  factory ColorPalette(String color) {
    return _cache.putIfAbsent(color, () => ColorPalette._(color));
  }
}
