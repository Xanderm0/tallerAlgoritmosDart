// 54. Procesamiento de 64 cuestionarios de 23 preguntas.

import 'dart:io';

void main() {
  const int N = 64;
  const int P = 23;

  double sumaPromedios = 0;
  double mayorProm = -1, menorProm = 999;
  int posMayor = 0, posMenor = 0;

  int contMenor3 = 0, contMayor4 = 0, cont45a5 = 0;

  for (int i = 1; i <= N; i++) {
    int PT = 0;

    for (int j = 1; j <= P; j++) {
      // Aquí deberías leer del usuario, pongo ejemplo:
      PT += 3; // valor de ejemplo
    }

    double prom = PT / P;
    sumaPromedios += prom;

    if (prom > mayorProm) {
      mayorProm = prom;
      posMayor = i;
    }
    if (prom < menorProm) {
      menorProm = prom;
      posMenor = i;
    }

    if (prom < 3) contMenor3++;
    if (prom > 4) contMayor4++;
    if (prom >= 4.5 && prom <= 5) cont45a5++;
  }

  print("Promedio general: ${sumaPromedios / N}");
  print("Promedio mayor: $mayorProm (Cuestionario $posMayor)");
  print("Promedio menor: $menorProm (Cuestionario $posMenor)");

  print("Porcentaje (<3) respecto (>4): ${contMenor3 / contMayor4 * 100}%");
  print("Porcentaje entre 4.5 y 5: ${cont45a5 / N * 100}%");
}
