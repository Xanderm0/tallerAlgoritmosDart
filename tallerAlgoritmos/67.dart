/*
67. Una deuda es de 12775 Bs.
El primer pago es de 100 Bs.
Cada pago aumenta 125 Bs respecto al anterior.

Determinar:
 - Número de pagos
 - Último pago
 - Tabla con cada pago y saldo restante

Respuesta esperada: 14 pagos, último = 1725.
*/

void main() {
  int deuda = 12775;
  int pago = 100;
  int numeroPago = 0;

  print("Pago\tMonto\tSaldo");

  while (deuda > 0) {
    numeroPago++;
    int monto = pago;
    deuda -= monto;
    if (deuda < 0) deuda = 0;

    print("$numeroPago\t$monto\t$deuda");

    pago += 125;
  }

  print("\nNúmero de pagos: $numeroPago");
  print("Último pago: ${pago - 125}");
}
