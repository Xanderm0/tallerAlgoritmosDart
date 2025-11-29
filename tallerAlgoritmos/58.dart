// 58. Interés diario sobre semanas.

import 'dart:io';

void main() {
  stdout.write("Capital: ");
  double capital = double.parse(stdin.readLineSync()!);

  stdout.write("Tasa (ej 0.06): ");
  double tasa = double.parse(stdin.readLineSync()!);

  stdout.write("Semanas: ");
  int semanas = int.parse(stdin.readLineSync()!);

  int dias = semanas * 7;

  for (int i = 1; i <= dias; i++) {
    double interesDia = capital * tasa / 365;
    capital += interesDia;
  }

  print("Capital acumulado = $capital");
}
