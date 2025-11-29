// 57. Raíz cuadrada con método de Herón.

import 'dart:io';

void main() {
  stdout.write("Número positivo: ");
  double N = double.parse(stdin.readLineSync()!);

  double X = 0.1;
  double RN = (X + N / X) / 2;

  while ((X - RN).abs() >= 0.000001) {
    X = RN;
    RN = (X + N / X) / 2;
  }

  print("Raíz aproximada = $RN");
}
