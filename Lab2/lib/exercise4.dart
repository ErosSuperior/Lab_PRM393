/// Exercise 4 – Intro to OOP
/// Goal: Practice classes, objects, constructors, inheritance, and overriding.

void exercise4() {
  // Instantiate using default constructor
  Car myCar = Car('Toyota');
  myCar.drive();

  // Instantiate using named constructor
  Car specialCar = Car.bmw();
  specialCar.drive();

  // Inheritance and method overriding
  ElectricCar myTesla = ElectricCar('Tesla', 100);
  myTesla.drive(); // Overridden method
}

class Car {
  String brand;

  Car(this.brand);

  // Named constructor
  Car.bmw() : brand = 'BMW';

  void drive() {
    print('The $brand car is driving.');
  }
}

class ElectricCar extends Car {
  int batteryLevel;

  ElectricCar(String brand, this.batteryLevel) : super(brand);

  // Method overriding
  @override
  void drive() {
    print('The Electric $brand is driving silently. Battery at $batteryLevel%.');
  }
}
