# Dart OOP Concepts: A Complete Guide

This document explains Dart's Object-Oriented Programming (OOP) features in a practical, example-rich format.

---

## Table of Contents

* [Classes & Objects](#classes--objects)
* [Constructors](#constructors)
* [Encapsulation (Getters & Setters)](#encapsulation-getters--setters)
* [Inheritance](#inheritance)
* [Polymorphism & Abstract Classes](#polymorphism--abstract-classes)
* [Mixins](#mixins)
* [Interfaces](#interfaces)
* [Extensions](#extensions)
* [Static Members](#static-members)
* [Factory Constructors](#factory-constructors)

---

## Classes & Objects

```dart
class Person {
  String name;
  int age;

  Person(this.name, this.age);
  void info() => print("$name is $age years old");
}
```

---

## Constructors

### Default

```dart
Person(this.name, this.age);
```

### Named

```dart
Person.young(this.name) : age = 18;
Person.old(this.name) : age = 50;
```

### Redirecting

```dart
Person.adult(String name) : this(name, 20);
```

---

## Encapsulation (Getters & Setters)

```dart
class Person {
  double _salary = 1000.0;

  double get salary => _salary;

  set salary(double value) {
    _salary = value > 0 ? value : 0;
  }
}
```

---

## Inheritance

```dart
class Animal {
  String name;
  Animal(this.name);

  void MakeSound() => print("Animal makes sound");
}

class Dog extends Animal {
  String breed;

  Dog(this.breed, super.name);

  @override
  void MakeSound() => print("Dog barks");
}
```

---

## Polymorphism & Abstract Classes

```dart
abstract class Shape {
  void draw();
}

class Rectangle extends Shape {
  void draw() => print("Drawing rectangle");
}

class Circle extends Shape {
  void draw() => print("Drawing circle");
}
```

---

## Mixins

```dart
mixin Swimmeable {
  void swim() => print("swimming");
}

mixin Diveable {
  void dive() => print("dive");
}

class Fish extends Animal with Swimmeable, Diveable {
  Fish(super.name);

  @override
  void swim() => print("fish is swimming");
}

mixin Makesound on Animal {
  void MakeSound() => print("Animal makes sound");
}
```

---

## Interfaces (implements)

```dart
abstract class Flyable {
  void fly();
}

abstract class Walkable {
  void walk();
}

class Bird implements Flyable, Walkable {
  void fly() => print("bird is flying");
  void walk() => print("bird is walking");
}
```

---

## Extensions

```dart
extension Run on Animal {
  void run() => print("$name is running");
}
```

---

## Static Members

```dart
class Calculator {
  static double pi = 3.14;
  static double square(double num) => num * num;
}
```

---

## Factory Constructors

### Custom Return Logic

```dart
class Car {
  String brand;
  Car(this.brand);

  factory Car.checkcar(String brand) {
    if (brand == "Tesla") return ElectricCar();
    return Car(brand);
  }
}

class ElectricCar extends Car {
  ElectricCar() : super("Tesla");
}
```

### Singleton Pattern

```dart
class Database {
  static Database? _instance;
  Database._();
  factory Database() => _instance ??= Database._();
}
```

### Object Caching

```dart
class ColorPalette {
  static final Map<String, ColorPalette> _cache = {};
  final String color;

  ColorPalette._(this.color);

  factory ColorPalette(String color) =>
      _cache.putIfAbsent(color, () => ColorPalette._(color));
}
```

---

## Summary

This guide covers all essential Dart OOP features with practical code examples:

* Classes, constructors, encapsulation
* Inheritance, polymorphism, interfaces
* Mixins and extensions
* Static members and factory patterns

---

## Author

**Amr Mohamed Nabih**
📧 [amrnabih112@gmail.com](mailto:amrnabih112@gmail.com) | 🌐 [GitHub](https://github.com/amrnabih113) | 💬 Discord: `amrnabih.`
