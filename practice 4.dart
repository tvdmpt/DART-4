// 1. Кружка и Человек
class Mug {
  String? _content;
  
  void fill(String liquid) => _content = liquid;
  void empty() => _content = null;
  String? getContent() => _content;
}

class Person {
  String name;
  Person(this.name);
  
  void drink(Mug mug) {
    if (mug.getContent() != null) {
      print('$name пьет ${mug.getContent()}');
      mug.empty();
    }
  }
}

// 2. Шкаф и системы хранения
class StorageSystem {
  List<String> items = [];
  
  void putItem(String item) => items.add(item);
  String? getItem() => items.isNotEmpty ? items.removeLast() : null;
}

class Cabinet {
  List<StorageSystem> systems;
  
  Cabinet(int systemCount) : systems = List.generate(systemCount, (_) => StorageSystem());
  
  void putItem(String item, int systemIndex) {
    if (systemIndex >= 0 && systemIndex < systems.length) {
      systems[systemIndex].putItem(item);
    }
  }
  
  String? getItem(int systemIndex) {
    if (systemIndex >= 0 && systemIndex < systems.length) {
      return systems[systemIndex].getItem();
    }
    return null;
  }
}

// 3. Гриф и Блины
class Plate {
  double weight;
  Plate(this.weight);
}

class Bar {
  double maxWeight;
  List<Plate> leftPlates = [];
  List<Plate> rightPlates = [];
  
  Bar(this.maxWeight);
  
  bool addLeftPlate(Plate plate) {
    if (getTotalWeight() + plate.weight <= maxWeight) {
      leftPlates.add(plate);
      return true;
    }
    return false;
  }
  
  bool addRightPlate(Plate plate) {
    if (getTotalWeight() + plate.weight <= maxWeight) {
      rightPlates.add(plate);
      return true;
    }
    return false;
  }
  
  double getTotalWeight() {
    double total = leftPlates.fold(0, (sum, p) => sum + p.weight);
    total += rightPlates.fold(0, (sum, p) => sum + p.weight);
    return total;
  }
}

// 4. Конвертер валют
class CurrencyConverter {
  Map<String, double> rates = {
    'USD': 1.0,
    'EUR': 0.92,
    'RUB': 98.5,
  };
  
  double convert(double amount, String from, String to) {
    double fromRate = rates[from] ?? 1.0;
    double toRate = rates[to] ?? 1.0;
    return (amount / fromRate) * toRate;
  }
}

// 5. Автомобиль
enum CarState { stop, drive, turn }

class Car {
  String model;
  CarState state = CarState.stop;
  
  Car(this.model);
  
  void stop() => state = CarState.stop;
  void drive() => state = CarState.drive;
  void turn() => state = CarState.turn;
  
  String getState() {
    switch(state) {
      case CarState.stop: return 'Стоп';
      case CarState.drive: return 'Ехать';
      case CarState.turn: return 'Повернуть';
    }
  }
}

// 6. Геометрические фигуры
abstract class Shape {
  double getArea();
}

class Rectangle extends Shape {
  double width, height;
  Rectangle(this.width, this.height);
  
  @override
  double getArea() => width * height;
}

class Triangle extends Shape {
  double base, height;
  Triangle(this.base, this.height);
  
  @override
  double getArea() => (base * height) / 2;
}

class Circle extends Shape {
  double radius;
  Circle(this.radius);
  
  @override
  double getArea() => 3.14159 * radius * radius;
}

// 7. Конвертер систем счисления
class NumberSystemConverter {
  String convertFromDecimal(int number, int base) {
    if (base == 2) return number.toRadixString(2);
    if (base == 8) return number.toRadixString(8);
    if (base == 16) return number.toRadixString(16);
    return number.toString();
  }
  
  int convertToDecimal(String number, int base) {
    return int.parse(number, radix: base);
  }
}

// 8. Коллекция фигур и поиск максимальной площади
class ShapeCollection {
  List<Shape> shapes = [];
  
  void addShape(Shape shape) => shapes.add(shape);
  
  Shape? getMaxAreaShape() {
    if (shapes.isEmpty) return null;
    return shapes.reduce((current, next) => 
      current.getArea() > next.getArea() ? current : next);
  }
}
