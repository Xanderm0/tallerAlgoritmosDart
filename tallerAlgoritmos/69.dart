/*
69. Dos números A y B son amigos si:
 suma(divisores de A) = B
 y suma(divisores de B) = A

Ejemplos:
 220 ↔ 284
 1184 ↔ 1210
 2620 ↔ 2924
 5020 ↔ 5564

Imprimir los primeros 4 pares de amigos.
*/

int sumaDiv(int n) {
  int s = 0;
  for (int i = 1; i < n; i++) {
    if (n % i == 0) s += i;
  }
  return s;
}

void main() {
  int pares = 0;
  int num = 1;

  while (pares < 4) {
    int b = sumaDiv(num);
    if (b > num && sumaDiv(b) == num) {
      print("$num y $b");
      pares++;
    }
    num++;
  }
}
