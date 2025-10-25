import 'dart:io';
import 'ejercicios.dart';

class Menu {
  void mostrarMenu() {
    while (true) {
      print('=== Menú de Ejercicios ===');
      print('1. Ejercicio 1');
      print('2. Ejercicio 2');
      print('3. Ejercicio 3');
      print('4. Ejercicio 4');
      print('5. Ejercicio 5');
      print('6. Ejercicio 6');
      print('7. Ejercicio 7');
      print('8. Ejercicio 8');
      print('9. Ejercicio 9');
      print('10. Ejercicio 10');
      print('11. Ejercicio 11');
      print('12. Ejercicio 12');
      print('13. Ejercicio 13');
      print('14. Ejercicio 14');
      print('15. Ejercicio 15');
      print('0. Salir');
      stdout.write('Seleccione una opción: ');

      String? opcion = stdin.readLineSync();

      if (opcion == "0") break;
      
      switch (opcion) {
        case "1":
          var ejercicio1 = Ejercicio1();
          ejercicio1.run();
          break;
        case "2":
          var ejercicio2 = Ejercicio2();
          ejercicio2.run();
          break;
        case "3":
          var ejercicio3 = Ejercicio3();
          ejercicio3.run();
          break;
        case "4":
          var ejercicio4 = Ejercicio4();
          ejercicio4.run();
          break;
        case "5":
          var ejercicio5 = Ejercicio5();
          ejercicio5.run();
          break;
        case "6":
          var ejercicio6 = Ejercicio6();
          ejercicio6.run();
          break;
        case "7":
          var ejercicio7 = Ejercicio7();
          ejercicio7.run();
          break;
        case "8":
          var ejercicio8 = Ejercicio8();
          ejercicio8.run();
          break;
        case "9":
          var ejercicio9 = Ejercicio9();
          ejercicio9.run();
          break;
        case "10":
          var ejercicio10 = Ejercicio10();
          ejercicio10.run();
          break;
        case "11":
          var ejercicio11 = Ejercicio11();
          ejercicio11.run();
          break;
        case "12":
          var ejercicio12 = Ejercicio12();
          ejercicio12.run();
          break;
        case "13":
          var ejercicio13 = Ejercicio13();
          ejercicio13.run();
          break;
        case "14":
          var ejercicio14 = Ejercicio14();
          ejercicio14.run();
          break;
        case "15":
          var ejercicio15 = Ejercicio15();
          ejercicio15.run();
          break;
        default:
          print('Opción no válida.');
          break;
      }

      print('\nPresione cualquier tecla para volver al menú...');
      stdin.readLineSync();
    }
  }
}