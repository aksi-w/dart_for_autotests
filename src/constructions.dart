/*Задание 1:
Используя switch, напишите программу в методе main(), которая выводит название месяца по номеру от 1 до 12.
 */

void main(){
// task 1
  int m = 8;
  switch(m){
    case 1:
      print("January");
      break;
    case 2:
      print("February");
      break;
    case 3:
      print("March");
      break;
    case 4:
      print("April");
      break;
    case 5:
      print("May");
      break;
    case 6:
      print("June");
      break;
    case 7:
      print("July");
      break;
    case 8:
      print("August");
      break;
    case 9:
      print("September");
      break;
    case 10:
      print("October");
      break;
    case 11:
      print("November");
      break;
    case 12:
      print("December");
      break;
  }
  task2();
}

/*Задание 2:
Используя циклы, напишите программу, которая выводит на консоль все четные числа от 0 до 100.
 */
void task2(){
  for (int i = 1; i <101; i++){
    if (i % 2 == 0){
      print(i);
    }
  }
}