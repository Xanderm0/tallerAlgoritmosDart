// 61. Diseñe un algoritmo o programa que permita calcular la multiplicación 
// de dos números utilizando el método de la multiplicación rusa. 
//
// El método consiste en:
//
// 1. Tomar dos números: multiplicador y multiplicando.
// 2. Repetir mientras el multiplicador sea mayor que 1:
//      - Dividir entre 2 el multiplicador (entero, sin decimales).
//      - Multiplicar por 2 el multiplicando.
//      - Si el multiplicador es impar, sumar el multiplicando a un acumulador.
// 3. Cuando el multiplicador llega a 1, también sumar el último multiplicando.
// 4. El resultado final de la suma es el producto.
//
// Ejemplo para 25 × 7:
// 25     7      (impar → suma = 7)
// 12     14     (par  → no suma)
// 6      28     (par  → no suma)
// 3      56     (impar → suma = 7 + 56 = 63)
// 1      112    (impar → suma = 63 + 112 = 175)
// Resultado = 175

import 'dart:io';

void main() {
  print("Ingrese el multiplicador:");
  int multiplicador = int.parse(stdin.readLineSync()!);

  print("Ingrese el multiplicando:");
  int multiplicando = int.parse(stdin.readLineSync()!);

  int m1 = multiplicador;
  int m2 = multiplicando;
  int suma = 0;

  while (m1 > 1) {
    // Si el multiplicador es impar, sumamos el multiplicando
    if (m1 % 2 != 0) {
      suma += m2;
    }

    // Se divide entre 2 el multiplicador (entero)
    m1 ~/= 2;

    // Se multiplica por 2 el multiplicando
    m2 *= 2;
  }

  // Cuando m1 llega a 1, también se suma m2
  suma += m2;

  print("El resultado es: $suma");
}
