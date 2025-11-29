// 55. Sumatoria S = Σ( (k^2 + 1) / k ) sin exceder 1000.

import 'dart:math';

void main() {
  double suma = 0;
  int k = 1;

  while (true) {
    double termino = (pow(k, 2) + 1) / k;

    if (suma + termino > 1000) break;

    suma += termino;
    k++;
  }

  print("Términos usados: ${k - 1}");
  print("Suma final: $suma");
}
