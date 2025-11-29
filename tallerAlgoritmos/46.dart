/*
46. Sea N y K dos enteros positivos, con K < N.
Se desea escribir un programa que muestre:
N, N-1, N-2, ... hasta llegar a K.
*/

import 'dart:io';

void main() {
  print("Ingrese N:");
  int N = int.parse(stdin.readLineSync()!);

  print("Ingrese K (menor que N):");
  int K = int.parse(stdin.readLineSync()!);

  for (int i = N; i >= K; i--) {
    print(i);
  }
}
