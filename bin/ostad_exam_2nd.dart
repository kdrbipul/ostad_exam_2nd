class Book {
  String title;
  String author;
  double price;

  Book(this.title, this.author, this.price);

  double discountedPrice(double discountPercent) {
    return price - (price * discountPercent / 100);
  }

  void printDetails() {
    print('Title: $title');
    print('Author: $author');
    print('Original Price: \$${price.toStringAsFixed(2)}');
  }
}

void bookExample() {
  Book book1 = Book('Flutter Basics', 'Md Abdul Kader', 500);
  Book book2 = Book('Dart Programming', 'John Doe', 400);

  book1.printDetails();
  print(
      'Discounted Price (10%): \$${book1.discountedPrice(10).toStringAsFixed(2)}');
  print('-------------------------');

  book2.printDetails();
  print(
      'Discounted Price (15%): \$${book2.discountedPrice(15).toStringAsFixed(2)}');
}

class Employee {
  String name;
  double salary;

  Employee(this.name, this.salary);
}

class Manager extends Employee {
  String department;

  Manager(String name, double salary, this.department) : super(name, salary);

  void displayInfo() {
    print('Manager Name: $name');
    print('Salary: \$${salary.toStringAsFixed(2)}');
    print('Department: $department');
  }
}

class Developer extends Employee {
  String programmingLanguage;

  Developer(String name, double salary, this.programmingLanguage)
      : super(name, salary);

  void displayInfo() {
    print('Developer Name: $name');
    print('Salary: \$${salary.toStringAsFixed(2)}');
    print('Programming Language: $programmingLanguage');
  }
}

void employeeExample() {
  Manager manager = Manager('Alice', 100000, 'HR');
  Developer developer = Developer('Bob', 90000, 'Flutter');

  manager.displayInfo();
  print('----------------------');
  developer.displayInfo();
}

abstract class Appliance {
  void turnOn();

  void turnOff();
}

class Fan extends Appliance {
  @override
  void turnOn() {
    print('Fan is now running');
  }

  @override
  void turnOff() {
    print('Fan is now stopped');
  }
}

class Light extends Appliance {
  @override
  void turnOn() {
    print('Light is switched on');
  }

  @override
  void turnOff() {
    print('Light is switched off');
  }
}

void applianceExample() {
  Fan fan = Fan();
  Light light = Light();

  fan.turnOn();
  fan.turnOff();

  light.turnOn();
  light.turnOff();
}

void main() {
  print('--- Book Example ---');
  bookExample();

  print('\n--- Employee Example ---');
  employeeExample();

  print('\n--- Appliance Example ---');
  applianceExample();
}
