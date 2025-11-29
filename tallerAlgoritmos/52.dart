// 52. Una persona debe realizar un muestreo con 100 personas para determinar 
// el promedio de peso de los niños, jóvenes, adultos y viejos que existen en 
// su zona habitacional. Conforme encuentra a las personas ingresa los datos 
// en la computadora, la cual mediante un programa las clasifica y despliega 
// los cuatro promedios requeridos. 
// Categorías según la edad:
// Niños: 0-12
// Jóvenes: 13-29
// Adultos: 30-59
// Viejos: 60+

import 'dart:io';

void main() {
  int ninos = 0, jovenes = 0, adultos = 0, viejos = 0;
  double sumaNinos = 0, sumaJovenes = 0, sumaAdultos = 0, sumaViejos = 0;

  for (int i = 1; i <= 100; i++) {
    print("Ingrese la edad de la persona $i:");
    int edad = int.parse(stdin.readLineSync()!);

    print("Ingrese el peso de la persona $i:");
    double peso = double.parse(stdin.readLineSync()!);

    if (edad >= 0 && edad <= 12) {
      ninos++;
      sumaNinos += peso;
    } else if (edad >= 13 && edad <= 29) {
      jovenes++;
      sumaJovenes += peso;
    } else if (edad >= 30 && edad <= 59) {
      adultos++;
      sumaAdultos += peso;
    } else if (edad >= 60) {
      viejos++;
      sumaViejos += peso;
    }
  }

  print("\n--- Promedios ---");

  print("Promedio niños: ${ninos > 0 ? (sumaNinos / ninos).toStringAsFixed(2) : "Sin datos"}");
  print("Promedio jóvenes: ${jovenes > 0 ? (sumaJovenes / jovenes).toStringAsFixed(2) : "Sin datos"}");
  print("Promedio adultos: ${adultos > 0 ? (sumaAdultos / adultos).toStringAsFixed(2) : "Sin datos"}");
  print("Promedio viejos: ${viejos > 0 ? (sumaViejos / viejos).toStringAsFixed(2) : "Sin datos"}");
}
