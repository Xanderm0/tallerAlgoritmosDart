/*
51. Calcular el término 12 y la suma de los 12 primeros términos
de la sucesión: 6, 11, 16, 21, ...
Resultado esperado:
a12 = 61
suma = 402
*/

void main() {
  int a1 = 6;
  int d = 5;
  int n = 12;

  // Término 12
  int a12 = a1 + (n - 1) * d;

  // Suma de los 12 términos
  int suma = (n * (a1 + a12)) ~/ 2;

  print("a12 = $a12");
  print("Suma de los 12 primeros términos = $suma");
}
