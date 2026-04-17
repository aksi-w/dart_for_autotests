void main() {
  print(func<int>([1, 2, 3]));
  print(func<String>(["l", "п"]));
}

/*Задание 1
Есть базовый класс Car, с базовыми свойствами для всех машин

Велосипеды и автомобили являются разными видами транспорта, с различными свойствами. Но, и велосипед и автомобили можно покрасить краской! Необходимо написать миксин, устанавливающий на выбор один из трех цветов для транспортного средства:
-Создайте enum Colors с цветами red, green, blue
-Создайти миксин Painter с свойством colorName:String и методом setColor(Colors color). В зависимости от значения enum, метод устанавливает название цвета 'red', 'green', 'blue'
-Примените миксин к транспортным средствам и инициализируйте покраску в конструкторе класса.
-Переопределите метод toString, чтобы он выводил "Грузовик color_name цвета"

Транспортные средства, наследуемые от класса Car приходят в движения от двигателя внутреннего сгорания. На велосипед двигатель установить нельзя.
-Напишите миксин, который реализует двигатель только у наследников Car
-Задайте свойство enginePower: int с произвольным значением - мощность двигателя
-Напишите функцию runEngine которая выводит строку "Двигатель работает. Максимальная скорость = мощности двигателя / вес автомобиля.
-В Truck и SportCar в методе run выполните метод runEngine
 */
abstract class Car {
  double get weight;

  void run();
}

class Truck extends Car with Painter, Engine {
  @override
  double get weight => 10;
  Truck() {
    setColor(Colors.green);
  }
  @override
  String toString() {
    return "Грузовик $colorName цвета";
  }

  @override
  void run() {
    runEngine();
  }
}

enum Colors { red, green, blue }

mixin Painter {
  String colorName = "";
  void setColor(Colors color) {
    switch (color) {
      case Colors.red:
        colorName = "red";
        break;
      case Colors.green:
        colorName = "green";
        break;
      case Colors.blue:
        colorName = "blue";
        break;
    }
  }
}

mixin Engine on Car{
  int enginePower = 120;
  void runEngine() {
    print("Двигатель работает. Максимальная скорость = ${enginePower / weight}");
  }
}

class Sportcar extends Car with Painter, Engine {
  @override
  double get weight => 2;

  Sportcar() {
    setColor(Colors.blue);
  }
  @override
  String toString() {
    return "Спорткар $colorName цвета";
  }

  @override
  void run() {
    runEngine();
  }
}

class Bike with Painter {
  Bike() {
    setColor(Colors.red);
  }
  @override
  String toString() {
    return "Велосипед $colorName цвета";
  }
}

/*Задание 2
Написать дженерик функцию, которая принимает в себя Iterable любого типа (но не dynamic) и возвращает первый элемент.
 */

T func<T>(Iterable<T> i){
  return i.first;
}
