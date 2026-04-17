import 'dart:io';

void main() async{
  //String stroke_name = await write();
  //print("Введена строка $stroke_name");
  readWords().listen((stroke_name){
    print("Введена строка $stroke_name");
  });

}

/*Задание 1:
Используя Future
-Напишите функцию, которая считывает данные с клавиатуры. Функция должна возвращать типизованный Future.
-Напишите код, который дожидается выполнения функции и распечатывает на консоль "Введена строка stroke_name".
 */

Future<String> write() async{
  String? name = stdin.readLineSync();
  return name ?? "";
}

/*Задание 2:
Используя Stream
-Напишите функцию, которая считывает данные с клавиатуры до тех пор, пока не будет введен строка "exit". Функция должна возвращать типизованный Stream.
-Напишите код, который прослушивает поток и распечатывает на консоль "Введена строка stroke_name" каждый раз, когда в потоке появляется новое событие.
 */
Stream<String> readWords() async*{
  while(true){
    String? a = stdin.readLineSync();
    if (a == "exit"){
      break;
    }
    yield a ?? "";
  }
}
