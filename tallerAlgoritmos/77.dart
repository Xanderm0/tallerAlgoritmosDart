/*


En este ejercicio hay q pedir la cantidad de habitantes de varios municipios
pero de 5 estados. El profe dice q no se pueden usar vectores asi q toca ir
sumando todo con acumuladores. Al final hay que sacar:
- El estado con más gente
- El estado con menos gente
- El porcentaje de los 5 estados respecto al total del país
- El promedio de habitantes por estado
*/

import 'dart:io';

void main() {
  print("=== Estadísticas de Población ===");

  const int numEstados = 5;

  String? estadoMayor;
  String? estadoMenor;
  int? pobMayor;
  int? pobMenor;

  int totalHabitantesEstados = 0;

  for (int i = 1; i <= numEstados; i++) {
    print("\n--- Estado #$i ---");

    stdout.write("Nombre del estado: ");
    String nombre = stdin.readLineSync()!;

    stdout.write("Cuántos municipios tiene este estado: ");
    int cantMun = int.parse(stdin.readLineSync()!);

    int sumaEstado = 0;

    for (int j = 1; j <= cantMun; j++) {
      stdout.write("Habitantes del municipio #$j: ");
      int hab = int.parse(stdin.readLineSync()!);
      sumaEstado += hab;
    }

    print("Total habitantes de $nombre: $sumaEstado");

    // Mayor población
    if (pobMayor == null || sumaEstado > pobMayor!) {
      pobMayor = sumaEstado;
      estadoMayor = nombre;
    }

    // Menor población
    if (pobMenor == null || sumaEstado < pobMenor!) {
      pobMenor = sumaEstado;
      estadoMenor = nombre;
    }

    totalHabitantesEstados += sumaEstado;
  }

  stdout.write("\nIngrese el total de habitantes del país: ");
  int totalPais = int.parse(stdin.readLineSync()!);

  double porcentaje = (totalHabitantesEstados / totalPais) * 100;
  double promedio = totalHabitantesEstados / numEstados;

  print("\n=== RESULTADOS ===");
  print("Estado con mayor población: $estadoMayor ($pobMayor habitantes)");
  print("Estado con menor población: $estadoMenor ($pobMenor habitantes)");
  print("Porcentaje de habitantes de los 5 estados respecto al país: ${porcentaje.toStringAsFixed(2)}%");
  print("Promedio de habitantes por estado: ${promedio.toStringAsFixed(2)}");

  print("\n=========================\n");
}
