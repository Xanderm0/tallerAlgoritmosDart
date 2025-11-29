/*
63. En una encuesta de alumnos se toma: edad, sexo, estado civil y especialidad.
Se debe calcular:
a) Promedio de edad de mujeres
b) Promedio de edad de hombres
c) Cantidad de hombres y mujeres
d) Porcentaje de cada estado civil
e) Cantidad y porcentaje por especialidad
f) Porcentaje de mujeres adultas (>21)
g) Porcentaje de hombres jóvenes (18–20)
h) Cantidad de hombres solteros y mujeres solteras
La encuesta termina cuando la edad ingresada sea 0.
*/

import 'dart:io';

void main() {
  int total = 0;
  int mujeres = 0, hombres = 0;
  int sumEdadM = 0, sumEdadH = 0;

  int solteros = 0, casados = 0, divorciados = 0, viudos = 0;

  int esp1 = 0, esp2 = 0, esp3 = 0;

  int mujeresAdultas = 0;
  int hombresJovenes = 0;

  int hombresSolteros = 0, mujeresSolteras = 0;

  while (true) {
    stdout.write("Edad (0 para terminar): ");
    int edad = int.parse(stdin.readLineSync()!);
    if (edad == 0) break;

    stdout.write("Sexo (M/F): ");
    String sexo = stdin.readLineSync()!.toUpperCase();

    stdout.write("Estado civil (1=Soltero, 2=Casado, 3=Divorciado, 4=Viudo): ");
    int ec = int.parse(stdin.readLineSync()!);

    stdout.write("Especialidad (1/2/3): ");
    int esp = int.parse(stdin.readLineSync()!);

    total++;

    if (sexo == "F") {
      mujeres++;
      sumEdadM += edad;
      if (edad > 21) mujeresAdultas++;
      if (ec == 1) mujeresSolteras++;
    } else {
      hombres++;
      sumEdadH += edad;
      if (edad > 17 && edad < 21) hombresJovenes++;
      if (ec == 1) hombresSolteros++;
    }

    if (ec == 1) solteros++;
    else if (ec == 2) casados++;
    else if (ec == 3) divorciados++;
    else viudos++;

    if (esp == 1) esp1++;
    else if (esp == 2) esp2++;
    else esp3++;
  }

  print("\n===== RESULTADOS =====");
  print("Promedio edad mujeres: ${mujeres == 0 ? 0 : sumEdadM / mujeres}");
  print("Promedio edad hombres: ${hombres == 0 ? 0 : sumEdadH / hombres}");
  print("Total mujeres: $mujeres");
  print("Total hombres: $hombres");

  print("\nPorcentajes estado civil:");
  print("Solteros: ${solteros * 100 / total}%");
  print("Casados: ${casados * 100 / total}%");
  print("Divorciados: ${divorciados * 100 / total}%");
  print("Viudos: ${viudos * 100 / total}%");

  print("\nEspecialidades:");
  print("Esp 1: $esp1 (${esp1 * 100 / total}%)");
  print("Esp 2: $esp2 (${esp2 * 100 / total}%)");
  print("Esp 3: $esp3 (${esp3 * 100 / total}%)");

  print("\nMujeres adultas (>21): ${mujeresAdultas * 100 / total}%");
  print("Hombres jóvenes (18-20): ${hombresJovenes * 100 / total}%");

  print("\nHombres solteros: $hombresSolteros");
  print("Mujeres solteras: $mujeresSolteras");
}
