/*
65. El sueldo básico es:
  100000 obrero
  165500 administrativo
  250000 ejecutivo

Asignaciones:
  +10% del sueldo por cada hijo (máx 5)
  +5% si asistencia > 95%

Deducciones:
  -10% caja de ahorros
  -2% seguro social

Imprimir: nombre, cédula, sueldo básico,
caja de ahorros, seguro social, sueldo neto.
*/

import 'dart:io';

void main() {
  stdout.write("Nombre: ");
  String nombre = stdin.readLineSync()!;

  stdout.write("Cédula: ");
  String cedula = stdin.readLineSync()!;

  stdout.write("Cargo (1=obrero, 2=adm, 3=ejec): ");
  int cargo = int.parse(stdin.readLineSync()!);

  stdout.write("Hijos: ");
  int hijos = int.parse(stdin.readLineSync()!);

  stdout.write("Asistencia en días: ");
  int dias = int.parse(stdin.readLineSync()!);

  double sueldo = cargo == 1 ? 100000 : cargo == 2 ? 165500 : 250000;

  double asignaciones = 0;

  if (hijos > 5) hijos = 5;
  asignaciones += sueldo * 0.10 * hijos;

  if (dias > 30 * 0.95) asignaciones += sueldo * 0.05;

  double caja = sueldo * 0.10;
  double seguro = sueldo * 0.02;

  double neto = sueldo + asignaciones - caja - seguro;

  print("\n===== RECIBO =====");
  print("Nombre: $nombre");
  print("Cédula: $cedula");
  print("Sueldo básico: $sueldo");
  print("Caja de ahorros: $caja");
  print("Seguro social: $seguro");
  print("Sueldo neto: $neto");
}
