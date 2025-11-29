/*


En este ejercicio hay que leer varios planetas y guardar su radio y su masa.
Despues calcular la densidad de cada planeta con la formula densidad = masa / volumen.
El volumen se halla con V = 4/3 * pi * r^3.
Al final mostrar cual planeta tiene la densidad mayor, cual la menor y la densidad promedio.
Tambien el radio promedio y la masa promedio.
*/

import 'dart:io';
import 'dart:math';

void main() {
  print("=== Datos de Planetas ===");

  stdout.write("Cuántos planetas quiere procesar: ");
  int n = int.parse(stdin.readLineSync()!);

  double densidadMayor = -1;
  double densidadMenor = double.infinity;

  double sumaDensidades = 0;

  double sumaRadios = 0;
  double sumaMasas = 0;

  for (int i = 1; i <= n; i++) {
    print("\n--- Planeta #$i ---");

    stdout.write("Radio (m): ");
    double radio = double.parse(stdin.readLineSync()!);

    stdout.write("Masa (kg): ");
    double masa = double.parse(stdin.readLineSync()!);

    double volumen = (4 / 3) * pi * pow(radio, 3);
    double densidad = masa / volumen;

    if (densidad > densidadMayor) densidadMayor = densidad;
    if (densidad < densidadMenor) densidadMenor = densidad;

    sumaDensidades += densidad;
    sumaRadios += radio;
    sumaMasas += masa;
  }

  print("\n=== RESULTADOS ===");

  print("Densidad mayor: ${densidadMayor.toStringAsExponential(4)} kg/m³");
  print("Densidad menor: ${densidadMenor.toStringAsExponential(4)} kg/m³");
  print("Densidad promedio: ${(sumaDensidades / n).toStringAsExponential(4)} kg/m³");

  print("\nRadio promedio: ${(sumaRadios / n).toStringAsFixed(2)} m");
  print("Masa promedio: ${(sumaMasas / n).toStringAsFixed(2)} kg");

  print("\n=====================\n");
}
