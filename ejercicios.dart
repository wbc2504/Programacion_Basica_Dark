import 'dart:io';
import 'dart:math';

class Ejercicio1 {
  void run() {
    /*Descripción: Solicita al usuario un número y eleva este número al cuadrado
    solo si es positivo. */
    stdout.write('Digita un numero: ');
    double num = double.parse(stdin.readLineSync()!);
    if (num > 0) {
      print('El cuadrado del numero es: ${num * num}');
    } else if (num < 0) {
      print('El numero es negativo');
    } else {
      print('El numero es cero');
    }
  }
}

class Ejercicio2 {
  /*Solicita al usuario dos números. Si el primero es mayor, devuelva
  su doble, de lo contrario devuelva el triple del segundo.  */
  void run() {
    stdout.write('Digita el primer numero: ');
    double num1 = double.parse(stdin.readLineSync()!);
    stdout.write('Digita el segundo numero: ');
    double num2 = double.parse(stdin.readLineSync()!);
    if (num1 > num2) {
      print('El doble del primer numero es: ${num1 * 2}');
    } else {
      print('El triple del segundo numero es: ${num2 * 3}');
    }
  }
}

class Ejercicio3 {
  /*Pide al usuario un número. Si es positivo, devuelve su raíz
  cuadrada, de lo contrario, devuelve su cuadrado.   */
  void run() {
    stdout.write('Digita un numero: ');
    double num = double.parse(stdin.readLineSync()!);
    if (num > 0) {
      print('La raiz cuadrada del numero es: ${sqrt(num)}');
    } else {
      print('El cuadrado del numero es: ${num * num}');
    }
  }
}

class Ejercicio4 {
  /*Pide al usuario el radio de un círculo y calcula su perímetro. */
  void run() {
    stdout.write('Digita el radio del circulo: ');
    double radio = double.parse(stdin.readLineSync()!);
    print('El perimetro del circulo es: ${2 * pi * radio}');
  }
}

class Ejercicio5 {
  /* Solicita al usuario un número entre 1 y 7 y muestra el día de la
  semana correspondiente, pero solo considerando los días laborables. */

  void run() {
    bool validar = true;
    int num = 0;

    while (validar) {
      stdout.write('Digita un numero entre 1 y 7: ');
      num = int.parse(stdin.readLineSync()!);
      if (num > 7 || num < 1) {
        print('El numero no esta dentro del rango solicitado');
      } else {
        validar = false;
      }
    }

    String dia;
    switch (num) {
      case 1:
        dia = 'Lunes';
        break;
      case 2:
        dia = 'Martes';
        break;
      case 3:
        dia = 'Miércoles';
        break;
      case 4:
        dia = 'Jueves';
        break;
      case 5:
        dia = 'Viernes';
        break;
      default:
        dia = 'Número inválido. Solo se consideran días laborables (1-5).';
    }
    print(dia);
  }
}

class Ejercicio6 {
  /* Solicita al usuario su salario anual y, si este excede los 12000,
  muestra el impuesto a pagar que es el 15% del excedente.  */
  void run() {
    stdout.write('Digita tu salario anual: ');
    double salario = double.parse(stdin.readLineSync()!);
    const double tope = 12000;
    if (salario > 12000) {
      print('El impuesto a pagar es: ${(salario - tope) * 0.15}');
    } else {
      print('No aplica para pagar impuestos');
    }
  }
}

class Ejercicio7 {
  /* Solicita dos números y muestra el residuo de la división del
  primero entre el segundo.  */

  void run() {
    stdout.write('Digita el primer numero: ');
    int num1 = int.parse(stdin.readLineSync()!);
    stdout.write('Digita el segundo numero, debe ser diferente de cero: ');
    int num2 = int.parse(stdin.readLineSync()!);

    while (num2 == 0) {
      stdout.write('El segundo numero no puede ser cero, digita otro nuevamente: ');
      num2 = int.parse(stdin.readLineSync()!);
    }

    print('El residuo entre el numero $num1 y el numero $num2 es: ${num1 % num2}');
  }
}

class Ejercicio8 {
  /* Calcula y muestra la suma de los números pares entre 1 y 50  */

  void run() {
    print('Suma de los numeros del 1 al 50');
    int cuenta = 0;
    for (int i = 2; i <= 50; i += 2) {
      cuenta = cuenta + i;
    }
    print('La suma de los numeros del 1 al 50 es: $cuenta');
  }
}

class Ejercicio9 {
  void run() {
    print('Ingrese la primera fracción (ejemplo: 1/2):');
    String input1 = stdin.readLineSync()!;

    print('Ingrese la segunda fracción (ejemplo: 1/3):');
    String input2 = stdin.readLineSync()!;

    var frac1 = parseFraction(input1);
    var frac2 = parseFraction(input2);

    int numerador = frac1.$1 * frac2.$2 - frac2.$1 * frac1.$2;
    int denominador = frac1.$2 * frac2.$2;

    int mcd = _mcd(numerador.abs(), denominador.abs());
    numerador ~/= mcd;
    denominador ~/= mcd;

    if (numerador == 0) {
      print('Resultado: 0');
    } else {
      print('Resultado: $numerador/$denominador');
    }
  }

  (int, int) parseFraction(String input) {
    var partes = input.split('/');
    int num = int.parse(partes[0]);
    int den = int.parse(partes[1]);
    return (num, den);
  }

  int _mcd(int a, int b) {
    while (b != 0) {
      int temp = b;
      b = a % b;
      a = temp;
    }
    return a;
  }
}

class Ejercicio10 {
  /*  Descripción: Pide una palabra al usuario y muestra la longitud de esa palabra.   */

  void run() {
    stdout.write('Digita una palabra: ');
    String palabra = stdin.readLineSync()!;

    int cantidadLetras = palabra.length;

    print('La cantidad de letras de la palabra $palabra es: $cantidadLetras');
  }
}

class Ejercicio11 {
  /*  Pide al usuario cuatro números y muestra el promedio.   */
  void run() {
    stdout.write('Digita el primer numero: ');
    double num1 = double.parse(stdin.readLineSync()!);
    stdout.write('Digita el segundo numero: ');
    double num2 = double.parse(stdin.readLineSync()!);
    stdout.write('Digita el tercer numero: ');
    double num3 = double.parse(stdin.readLineSync()!);
    stdout.write('Digita el cuarto numero: ');
    double num4 = double.parse(stdin.readLineSync()!);
    print('El promedio de los 4 numeros digitados es: ${(num1 + num2 + num3 + num4) / 4}');
  }
}

class Ejercicio12 {
  /* Pide al usuario cinco números y muestra el más pequeño. */

  void run() {
    stdout.write('Digita el primer numero: ');
    int num1 = int.parse(stdin.readLineSync()!);
    stdout.write('Digita el segundo numero: ');
    int num2 = int.parse(stdin.readLineSync()!);
    stdout.write('Digita el tercer numero: ');
    int num3 = int.parse(stdin.readLineSync()!);
    stdout.write('Digita el cuarto numero: ');
    int num4 = int.parse(stdin.readLineSync()!);
    stdout.write('Digita el quinto numero: ');
    int num5 = int.parse(stdin.readLineSync()!);

    int menor = num1;
    if (num2 < menor) menor = num2;
    if (num3 < menor) menor = num3;
    if (num4 < menor) menor = num4;
    if (num5 < menor) menor = num5;

    print('El numero menor de los 5 digitados es: $menor');
  }
}

class Ejercicio13 {
  /* Pide una palabra al usuario y devuelve el número de vocales en
  esa palabra. */

  void run() {
    stdout.write('Digita una palabra: ');
    String palabra = stdin.readLineSync()!.toLowerCase();

    int contador = 0;
    for (int i = 0; i < palabra.length; i++) {
      if (palabra[i] == 'a' || palabra[i] == 'e' || palabra[i] == 'i' || palabra[i] == 'o' || palabra[i] == 'u') {
        contador++;
      }
    }

    print('La cantidad de vocales de la palabra $palabra es: $contador');
  }
}

class Ejercicio14 {
  /*  Pide un número al usuario y devuelve el factorial de ese número. 
  */
  void run() {
    stdout.write('Digita un numero entero: ');
    int numero = int.parse(stdin.readLineSync()!);
    int factorial = 1;
    
    for (int i = 1; i <= numero; i++) {
      factorial = factorial * i;
    }

    print('El factorial del numero $numero es: $factorial');
  }
}

class Ejercicio15 {
  /**Descripción: Pide un número al usuario y verifica si está en el rango de 10 a 20 (ambos incluidos).*/
  void run() {
    stdout.write('Digita un numero: ');
    double numero = double.parse(stdin.readLineSync()!);

    if (numero >= 10 && numero <= 20) {
      print('Numero $numero dentro del rango');
    } else {
      print('Numero $numero fuera del rango');
    }
  }
}