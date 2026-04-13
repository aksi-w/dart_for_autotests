void main(){
  task1();
  task2();
  print(task3(true, true, 2000));
}


/*Задание 1:
Создать текстовую переменную a = ‘hello world’; Написать функцию, которая меняет порядок слов на обратный.
Например было ‘hello world’, стало ‘world hello’
 */
var a = 'hello world';
void task1(){
  var n = a.split(" ").reversed.join(" ");
  print(n);
}

/*Задание 2:
Создать и проинициализировать массив чисел с произвольным размером.
Написать функцию, которая вычисляет среднее арифметическое число массива и возвращает результат. Вывести результат в консоли.
 */
void task2(){
  var list = [1,4,5,8,5,10];
  var len = list.length;
  var sum = 0;
  var res = 0.0;
  for (var i in list){
     sum += i;
  }
  res = sum/len;
  print("Среднее арифметическое: $res");
}

/*Задание 3:
Написать функцию, которая вернет bool возможности получить подарок у покупателя
Параметрами функции являются bool “крупный город“, bool “новый покупатель” и int “стоимость заказа”.
Правила:
-Минимальный порог заказа для получения подарков у новых покупателей (без заказов) – 800 р., у покупателей с заказами – 1990 р.
-Подарочный каталог доступен только в крупных городах
 */
bool task3(bool isBigCity, bool isExistingCustomer, int orderPrice) {
  if (!isBigCity) {
    return false;
  }
  int price = isExistingCustomer ? 1990 : 800;
  return orderPrice >= price;
}