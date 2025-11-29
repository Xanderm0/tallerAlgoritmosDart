/*
70. Se ingresan temperaturas diarias (max, min).
Rango válido: 14°C a 30°C.
Fin con par: 0,0.

Calcular:
 g. Número total de días ingresados
 h. Media máxima y mínima
 i. Número de errores (fuera de rango)
 j. Porcentaje de errores
*/

import 'dart:io';

void main() {
  int dias = 0;
  int errores = 0;

  double sumaMax = 0;
  double sumaMin = 0;

  while (true) {
    stdout.write("\nTemp máxima (0 para terminar): ");
    double max = double.parse(stdin.readLineSync()!);
    stdout.write("Temp mínima: ");
    double min = double.parse(stdin.readLineSync()!);

    if (max == 0 && min == 0) break;

    dias++;

    bool error = false;

    if (max < 14 || max > 30) error = true;
    if (min < 14 || min > 30) error = true;

    if (error) {
      errores++;
      continue;
    }

    sumaMax += max;
    sumaMin += min;
  }

  print("\n===== RESULTADOS =====");
  print("Días procesados: $dias");
  print("Media máxima: ${dias == 0 ? 0 : sumaMax / dias}");
  print("Media mínima: ${dias == 0 ? 0 : sumaMin / dias}");
  print("Errores: $errores");
  print("Porcentaje de errores: ${dias == 0 ? 0 : errores * 100 / dias}%");
}
