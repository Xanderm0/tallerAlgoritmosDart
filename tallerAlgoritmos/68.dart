/*
68. Un número perfecto es aquel cuya suma de divisores propios = número.
Ejemplo: 6 → 1+2+3 = 6

Imprimir los 3 primeros números perfectos.
*/

bool esPerfecto(int n) {
  int suma = 0;
  for (int i = 1; i < n; i++) {
    if (n % i == 0) suma += i;
  }
  return suma == n;
}

void main() {
  int encontrados = 0;
  int num = 1;

  while (encontrados < 3) {
    if (esPerfecto(num)) {
      print(num);
      encontrados++;
    }
    num++;
  }
}
