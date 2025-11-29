// 59. Notas de Matemática, Programación e Inglés.
// Iteraciones indeterminadas hasta nota = -1.

import 'dart:io';

void main() {
  double menorProg = 999;
  int sinIngles = 0, conIngles = 0;
  int aprobaronTodas = 0;
  double sumaProg = 0;
  int contProg = 0;
  int matPresentaron = 0, matReprobaron = 0;

  while (true) {
    stdout.write("Nota Matemática (-1 para terminar): ");
    double mat = double.parse(stdin.readLineSync()!);
    if (mat == -1) break;

    stdout.write("Nota Programación: ");
    double pro = double.parse(stdin.readLineSync()!);

    stdout.write("Nota Inglés (0 si no presentó): ");
    double ing = double.parse(stdin.readLineSync()!);

    // Programación
    if (pro < menorProg) menorProg = pro;
    sumaProg += pro;
    contProg++;

    // inglés
    if (ing == 0) sinIngles++; else conIngles++;

    // aprobaron todo
    if (mat >= 10 && pro >= 10 && ing >= 10) aprobaronTodas++;

    // matemática
    matPresentaron++;
    if (mat < 10) matReprobaron++;
  }

  print("Nota menor Programación: $menorProg");
  print("Porcentaje que NO presentaron inglés: ${sinIngles / conIngles * 100}%");
  print("Aprobaron todas: $aprobaronTodas");
  print("Promedio Programación: ${sumaProg / contProg}");
  print("Porcentaje que reprobaron Matemática: ${matReprobaron / matPresentaron * 100}%");
}
