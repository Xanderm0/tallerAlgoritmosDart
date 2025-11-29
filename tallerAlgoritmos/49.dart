/*
49. 100 personas respondieron 3 preguntas.
Se debe determinar:

a) Correctas las tres.
b) Correctas solo 1 y 2.
c) Correctas solo 1 y 3.
d) Correctas solo 2 y 3.
e) Correcta la 1 por lo menos.
f) Correcta la 2 por lo menos.
g) Correcta la 3 por lo menos.
h) Ninguna correcta.

Para cada persona se ingresan 3 valores: 0 = incorrecto, 1 = correcto.
*/

import 'dart:io';

void main() {
  int t123 = 0;
  int t12 = 0;
  int t13 = 0;
  int t23 = 0;
  int t1 = 0;
  int t2 = 0;
  int t3 = 0;
  int ninguna = 0;

  for (int i = 1; i <= 100; i++) {
    print("Persona $i - Ingrese respuestas (1 o 0):");

    int p1 = int.parse(stdin.readLineSync()!);
    int p2 = int.parse(stdin.readLineSync()!);
    int p3 = int.parse(stdin.readLineSync()!);

    if (p1 == 1 && p2 == 1 && p3 == 1) t123++;

    if (p1 == 1 && p2 == 1 && p3 == 0) t12++;
    if (p1 == 1 && p2 == 0 && p3 == 1) t13++;
    if (p1 == 0 && p2 == 1 && p3 == 1) t23++;

    if (p1 == 1) t1++;
    if (p2 == 1) t2++;
    if (p3 == 1) t3++;

    if (p1 == 0 && p2 == 0 && p3 == 0) ninguna++;
  }

  print("\nResultados:");
  print("a) Tres correctas: $t123");
  print("b) Solo 1 y 2: $t12");
  print("c) Solo 1 y 3: $t13");
  print("d) Solo 2 y 3: $t23");
  print("e) Al menos la 1: $t1");
  print("f) Al menos la 2: $t2");
  print("g) Al menos la 3: $t3");
  print("h) Ninguna correcta: $ninguna");
}
