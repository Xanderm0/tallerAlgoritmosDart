/*
66. Una aerolínea procesa varios vuelos. Para cada vuelo hay varios pasajeros y cada pasajero
tiene varias maletas (sin usar vectores ni matrices).

Tarifas por peso:
 1–3 kg       = 0 Bs
 3.01–6 kg    = 600 Bs
 6.01–9 kg    = 1200 Bs
 9.01–12 kg   = 1500 Bs
 12.01–15 kg  = 2000 Bs
 >15 kg       = 2500 Bs

Debe imprimir:
 i.   Por pasajero: vuelo, código abordo, nombre, total kg y monto total.
 ii.  Por pasajero: vuelo, nombre y la maleta con mayor peso.
 iii. Por vuelo: pasajero con mayor y menor peso total.
 iv.  Por vuelo: monto total pagado por equipaje.
 v.   Porcentaje de pasajeros que no pagaron equipaje.

* No se pueden usar vectores ni listas.
* Finaliza cuando número de vuelo = 0.
*/

import 'dart:io';

double tarifa(double kg) {
  if (kg <= 3) return 0;
  if (kg <= 6) return 600;
  if (kg <= 9) return 1200;
  if (kg <= 12) return 1500;
  if (kg <= 15) return 2000;
  return 2500;
}

void main() {
  while (true) {
    stdout.write("\nNúmero de vuelo (0 para salir): ");
    String vuelo = stdin.readLineSync()!;
    if (vuelo == "0") break;

    double totalVuelo = 0;
    double mayorPesoVuelo = -1;
    double menorPesoVuelo = 999999;
    String pasajeroMayor = "";
    String pasajeroMenor = "";

    int pasajerosSinPago = 0;
    int totalPasajeros = 0;

    while (true) {
      stdout.write("\nCódigo de abordo (0 para pasar a siguiente vuelo): ");
      String codigo = stdin.readLineSync()!;
      if (codigo == "0") break;

      stdout.write("Nombre pasajero: ");
      String nombre = stdin.readLineSync()!;

      double totalKg = 0;
      double mayorMaleta = 0;
      String maletaMayor = "";

      while (true) {
        stdout.write("Código maleta (0 para terminar maletas): ");
        String codMaleta = stdin.readLineSync()!;
        if (codMaleta == "0") break;

        stdout.write("Peso maleta: ");
        double kg = double.parse(stdin.readLineSync()!);

        totalKg += kg;

        if (kg > mayorMaleta) {
          mayorMaleta = kg;
          maletaMayor = codMaleta;
        }
      }

      double monto = tarifa(totalKg);
      if (monto == 0) pasajerosSinPago++;
      totalPasajeros++;

      print("\n--- PASAJERO ---");
      print("Vuelo: $vuelo");
      print("Código: $codigo");
      print("Nombre: $nombre");
      print("Total KG: $totalKg");
      print("Monto a pagar: $monto Bs");
      print("Maleta más pesada: $maletaMayor ($mayorMaleta kg)");

      totalVuelo += monto;

      if (totalKg > mayorPesoVuelo) {
        mayorPesoVuelo = totalKg;
        pasajeroMayor = nombre;
      }
      if (totalKg < menorPesoVuelo) {
        menorPesoVuelo = totalKg;
        pasajeroMenor = nombre;
      }
    }

    print("\n====== RESUMEN DEL VUELO $vuelo ======");
    print("Pasajero con mayor peso: $pasajeroMayor ($mayorPesoVuelo kg)");
    print("Pasajero con menor peso: $pasajeroMenor ($menorPesoVuelo kg)");
    print("Monto total cobrado: $totalVuelo Bs");
    if (totalPasajeros > 0) {
      double porcSinPago = pasajerosSinPago * 100 / totalPasajeros;
      print("Porcentaje de pasajeros sin pago: $porcSinPago%");
    }
  }
}
