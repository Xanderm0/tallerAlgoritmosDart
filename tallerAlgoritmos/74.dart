/*


En este ejercicio hay que pedir varios numeros enteros que representan las temperaturas
de un sensor. Con eso calcular:
- La temperatura mayor
- La temperatura menor
- La temperatura promedio
- Cuántas temperaturas estuvieron arriba del promedio
- Cuántas estuvieron abajo del promedio
El programa tiene que pedir la cantidad de datos primero.
*/

import 'dart:io';

void main() {
  print("=== Lectura de temperaturas ===");

  stdout.write("Cuántas temperaturas quiere ingresar: ");
  int n = int.parse(stdin.readLineSync()!);

  List<int> temps = [];

  for (int i = 1; i <= n; i++) {
    stdout.write("Temperatura #$i: ");
    int t = int.parse(stdin.readLineSync()!);
    temps.add(t);
  }

  int mayor = temps.reduce((a, b) => a > b ? a : b);
  int menor = temps.reduce((a, b) => a < b ? a : b);

  double promedio = temps.reduce((a, b) => a + b) / n;

  int arriba = temps.where((t) => t > promedio).length;
  int abajo = temps.where((t) => t < promedio).length;

  print("\n=== RESULTADOS ===");

  print("Temperatura mayor: $mayor");
  print("Temperatura menor: $menor");
  print("Promedio: ${promedio.toStringAsFixed(2)}");

  print("\nCantidad arriba del promedio: $arriba");
  print("Cantidad abajo del promedio: $abajo");

  print("\n=====================\n");
}
