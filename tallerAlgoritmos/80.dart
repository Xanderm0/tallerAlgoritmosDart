/*
La OCEI quiere saber sobre desempleo, analfabetismo y profesionales en los estados, ciudades y municipios.
Por cada persona mayor de 18 se pide: edad, nivel de educación (N/B/S/P), situación (D/E).
Hay que calcular:
- Por municipio: cuántos desempleados, sin educación y mayores de 25 años
- Cuáles ciudades tienen más del 50% de personas así
- Qué estado tiene mayor porcentaje de profesionales desempleados
*/

import 'dart:io';

void main() {
  print("=== Situación del país ===");

  stdout.write("Cantidad de estados: ");
  int estados = int.parse(stdin.readLineSync()!);

  String estadoMayorProDesempleo = '';
  double mayorPorcentajeProDesempleo = -1;

  for (int e = 1; e <= estados; e++) {
    print("\n--- Estado #$e ---");

    stdout.write("Código del estado: ");
    String codEstado = stdin.readLineSync()!;

    stdout.write("Cantidad de ciudades en este estado: ");
    int ciudades = int.parse(stdin.readLineSync()!);

    int totalProfesionales = 0;
    int profesionalesDesempleados = 0;

    for (int c = 1; c <= ciudades; c++) {
      print("\nCiudad #$c");

      stdout.write("Código de la ciudad: ");
      String codCiudad = stdin.readLineSync()!;

      stdout.write("Cantidad de municipios en esta ciudad: ");
      int municipios = int.parse(stdin.readLineSync()!);

      int personasCumplen = 0;
      int totalPersonas = 0;

      for (int m = 1; m <= municipios; m++) {
        print("\nMunicipio #$m");

        stdout.write("Código del municipio: ");
        String codMunicipio = stdin.readLineSync()!;

        stdout.write("Cantidad de personas en este municipio: ");
        int cantidadPersonas = int.parse(stdin.readLineSync()!);

        for (int p = 1; p <= cantidadPersonas; p++) {
          stdout.write("Edad: ");
          int edad = int.parse(stdin.readLineSync()!);

          stdout.write("Nivel educacion (N/B/S/P): ");
          String nivel = stdin.readLineSync()!.toUpperCase();

          stdout.write("Situacion (D/E): ");
          String situacion = stdin.readLineSync()!.toUpperCase();

          if (nivel == 'P') totalProfesionales++;
          if (nivel == 'P' && situacion == 'D') profesionalesDesempleados++;

          if (edad > 25 && nivel == 'N' && situacion == 'D') {
            personasCumplen++;
          }

          totalPersonas++;
        }

        print("Municipio $codMunicipio: personas desempleadas, sin educacion y >25 años = $personasCumplen");
      }

      double porcentajeCiudad = (totalPersonas > 0) ? (personasCumplen * 100 / totalPersonas) : 0;
      if (porcentajeCiudad > 50) {
        print("Ciudad $codCiudad tiene más del 50% de personas que cumplen los criterios.");
      }
    }

    double porcentajeProDesempleo = (totalProfesionales > 0) ? (profesionalesDesempleados * 100 / totalProfesionales) : 0;
    if (porcentajeProDesempleo > mayorPorcentajeProDesempleo) {
      mayorPorcentajeProDesempleo = porcentajeProDesempleo;
      estadoMayorProDesempleo = codEstado;
    }
  }

  print("\n=== RESULTADOS GENERALES ===");
  print("Estado con mayor porcentaje de profesionales desempleados: $estadoMayorProDesempleo (${mayorPorcentajeProDesempleo.toStringAsFixed(2)}%)");

  print("\n=====================\n");
}
