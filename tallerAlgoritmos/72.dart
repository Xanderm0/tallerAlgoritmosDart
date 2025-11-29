/*


La NASA quiere que uno calcule la fuerza de atracción entre la tierra y varios satelites.
Por cada satelite nos dan su masa y la altura a la que esta. Con eso uno debe usar la
fórmula F = G * m * M / r^2 donde G es la constante grav, m es la masa del satelite,
M la masa de la tierra y r la distancia entre ambos. El programa debe sacar:
- La mayor fuerza de atraccion y la menor.
- La fuerza de atraccion promedio.
- La mayor masa de los satelites.
- La masa promedio.
- La menor altura y la mayor altura.
(Todo pidiendo los datos del usuario)
*/

import 'dart:io';
import 'dart:math';

void main() {
  const double G = 6.67259e-11;
  const double M_Tierra = 5.97e24;
  const double RadioTierra = 6_371_000; // en metros

  print("=== Cálculo de fuerzas de atracción Tierra - Satélites ===");

  stdout.write("Cantidad de satélites a procesar: ");
  int n = int.parse(stdin.readLineSync()!);

  double? fuerzaMayor;
  double? fuerzaMenor;

  double sumaFuerzas = 0;

  double masaMayor = 0;
  double sumaMasas = 0;

  double menorAltura = double.infinity;
  double mayorAltura = 0;

  for (int i = 1; i <= n; i++) {
    print("\n--- Satélite #$i ---");

    stdout.write("Masa (kg): ");
    double masa = double.parse(stdin.readLineSync()!);

    stdout.write("Altura sobre la superficie (m): ");
    double altura = double.parse(stdin.readLineSync()!);

    // Distancia total al centro de la Tierra
    double r = RadioTierra + altura;

    // Fuerza de atracción
    double fuerza = G * masa * M_Tierra / pow(r, 2);

    // Mayor y menor fuerza
    if (fuerzaMayor == null || fuerza > fuerzaMayor!) {
      fuerzaMayor = fuerza;
    }

    if (fuerzaMenor == null || fuerza < fuerzaMenor!) {
      fuerzaMenor = fuerza;
    }

    sumaFuerzas += fuerza;

    // Masa mayor
    if (masa > masaMayor) masaMayor = masa;
    sumaMasas += masa;

    // Mayor y menor altura
    if (altura < menorAltura) menorAltura = altura;
    if (altura > mayorAltura) mayorAltura = altura;
  }

  print("\n=== RESULTADOS ===");

  print("Mayor fuerza de atracción: ${fuerzaMayor!.toStringAsExponential(4)} N");
  print("Menor fuerza de atracción: ${fuerzaMenor!.toStringAsExponential(4)} N");
  print("Fuerza de atracción promedio: ${(sumaFuerzas / n).toStringAsExponential(4)} N");

  print("\nMayor masa registrada: ${masaMayor.toStringAsFixed(2)} kg");
  print("Masa promedio: ${(sumaMasas / n).toStringAsFixed(2)} kg");

  print("\nMenor altura: ${menorAltura.toStringAsFixed(2)} m");
  print("Mayor altura: ${mayorAltura.toStringAsFixed(2)} m");

  print("\n=====================\n");
}
