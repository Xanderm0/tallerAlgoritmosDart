// 60. Cálculo de intereses / descuento según días transcurridos.

import 'dart:io';

void main() {
  while (true) {
    stdout.write("Número de factura (0 para terminar): ");
    int num = int.parse(stdin.readLineSync()!);
    if (num == 0) break;

    stdout.write("Cliente: ");
    String cli = stdin.readLineSync()!;

    stdout.write("Monto de factura: ");
    double monto = double.parse(stdin.readLineSync()!);

    stdout.write("Días transcurridos: ");
    int dias = int.parse(stdin.readLineSync()!);

    double interes = 0, descuento = 0;

    if (dias > 60) {
      interes = monto * 0.08;
    } else if (dias >= 31 && dias <= 59) {
      interes = monto * 0.06;
    } else if (dias < 15) {
      descuento = monto * 0.02;
    }

    double total = monto + interes - descuento;

    print("\nFactura $num");
    print("Cliente: $cli");
    print("Monto original: $monto");
    print("Interés de mora: $interes");
    print("Descuento por pronto pago: $descuento");
    print("Monto final a pagar: $total\n");
  }
}
