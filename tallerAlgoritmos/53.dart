// 53. Nómina semanal para M empleados.

import 'dart:io';

void main() {
  // Solicitar la cantidad de empleados
  stdout.write("Ingrese la cantidad de empleados: ");
  int M = int.parse(stdin.readLineSync()!);

  int totalV1 = 0, totalV2 = 0, totalV3 = 0;
  int totalEImpar = 0;

  int sumaEdades = 0;
  double totalGeneral = 0;

  for (int i = 1; i <= M; i++) {
    print("\nEmpleado $i:");

    stdout.write("Nombre: ");
    String nombre = stdin.readLineSync()!;

    stdout.write("Nacionalidad (V/E): ");
    String nac = stdin.readLineSync()!.toUpperCase();

    stdout.write("Edad: ");
    int edad = int.parse(stdin.readLineSync()!);

    stdout.write("Tipo (1/2/3): ");
    int tipo = int.parse(stdin.readLineSync()!);

    stdout.write("Horas trabajadas: ");
    int horas = int.parse(stdin.readLineSync()!);

    // Pago por tipo:
    int tarifa = (tipo == 1) ? 5000 : (tipo == 2) ? 10000 : 15000;

    double sueldoBasico = tarifa * horas.toDouble();
    double seguro = (sueldoBasico > 100000) ? sueldoBasico * 0.03 : 0;
    double sueldoNeto = sueldoBasico - seguro;

    totalGeneral += sueldoNeto;
    sumaEdades += edad;

    // Contadores según nacionalidad y tipo
    if (nac == "V") {
      if (tipo == 1) totalV1++;
      if (tipo == 2) totalV2++;
      if (tipo == 3) totalV3++;
    }

    if (nac == "E" && edad % 2 != 0) totalEImpar++;

    // Mostrar resultados individuales
    print("Sueldo básico = ${sueldoBasico.toStringAsFixed(2)}");
    print("Seguro social = ${seguro.toStringAsFixed(2)}");
    print("Sueldo neto = ${sueldoNeto.toStringAsFixed(2)}");
  }

  // Mostrar totales y promedios
  print("\n--- Resumen ---");
  print("Total Venezolanos tipo 1: $totalV1");
  print("Total Venezolanos tipo 2: $totalV2");
  print("Total Venezolanos tipo 3: $totalV3");
  print("Total Extranjeros con edad impar: $totalEImpar");
  print("Promedio de edades: ${(sumaEdades / M).toStringAsFixed(2)}");
  print("Total general a pagar: ${totalGeneral.toStringAsFixed(2)}");
}
