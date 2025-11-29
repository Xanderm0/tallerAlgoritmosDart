/*


La UNICEF quiere sacar unos datos sobre los niños huerfanos de los orfanatos del pais.
Por cada niño hay que pedir: sexo, edad, nombre del orfanato y el estado donde esta ese orfanato.
Entonces el programa debe calcular:
- El porcentaje de los niños que vienen del estado Tachira y del Distrito Capital del total nacional.
- Cuantos niños hay en cada grupo de edad:
    Grupo 1: menos de 1 año
    Grupo 2: entre 1 y 3 años
    Grupo 3: entre 4 y 6 años
    Grupo 4: mas de 6 años
- Cuantos niños y cuantas niñas hay y el porcentaje que representa cada uno.
*/ 

import 'dart:io';

void main() {
  print("=== Estadísticas UNICEF ===");

  stdout.write("Cantidad de niños a ingresar: ");
  int total = int.parse(stdin.readLineSync()!);

  int tachira = 0;
  int distritoCapital = 0;

  int g1 = 0, g2 = 0, g3 = 0, g4 = 0;

  int ninos = 0;
  int ninas = 0;

  for (int i = 1; i <= total; i++) {
    print("\n--- Niño #$i ---");

    stdout.write("Sexo (M/F): ");
    String sexo = stdin.readLineSync()!.trim().toUpperCase();

    stdout.write("Edad (en años): ");
    double edad = double.parse(stdin.readLineSync()!.trim());

    stdout.write("Nombre del orfanato: ");
    String orfanato = stdin.readLineSync()!;

    stdout.write("Estado del orfanato: ");
    String estado = stdin.readLineSync()!.trim().toLowerCase();

    // Conteo de estados
    if (estado.contains("tachira") || estado.contains("táchira")) {
      tachira++;
    }
    if (estado.contains("distrito capital") || estado.contains("caracas")) {
      distritoCapital++;
    }

    // Grupos de edad
    if (edad < 1) {
      g1++;
    } else if (edad >= 1 && edad <= 3) {
      g2++;
    } else if (edad >= 4 && edad <= 6) {
      g3++;
    } else {
      g4++;
    }

    // Sexo
    if (sexo == "M") {
      ninos++;
    } else if (sexo == "F") {
      ninas++;
    }
  }

  print("\n=== RESULTADOS ===");

  print("\n--- Porcentajes por estado ---");
  print("Táchira: ${(tachira * 100 / total).toStringAsFixed(2)}%");
  print("Distrito Capital: ${(distritoCapital * 100 / total).toStringAsFixed(2)}%");

  print("\n--- Grupos de edad ---");
  print("Grupo 1 (<1 año): $g1");
  print("Grupo 2 (1-3 años): $g2");
  print("Grupo 3 (4-6 años): $g3");
  print("Grupo 4 (>6 años): $g4");

  print("\n--- Niños y Niñas ---");
  print("Niños: $ninos (${(ninos * 100 / total).toStringAsFixed(2)}%)");
  print("Niñas: $ninas (${(ninas * 100 / total).toStringAsFixed(2)}%)");

  print("\n=====================\n");
}
