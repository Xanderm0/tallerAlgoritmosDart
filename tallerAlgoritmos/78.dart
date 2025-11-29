/*


Esta empresa vende productos ceramicos y cada sucursal tiene varios puntos de venta.
Cada punto de venta vende tres productos y se sabe cuántas unidades vendieron. El 10%
de las ventas brutas se reparte entre los vendedores. Hay que sacar por punto de venta:
- Código, unidades vendidas, monto neto, comisión a vendedores y código del producto que menos vendio
Por sucursal:
- Código, monto total vendido, porcentaje alcanzado, punto que mas pagó en comision
Al final:
- Porcentaje de sucursales que alcanzaron el monto esperado.
*/

import 'dart:io';

void main() {
  print("=== Control de Ventas Cerámicos ===");

  stdout.write("Cantidad de sucursales: ");
  int sucursales = int.parse(stdin.readLineSync()!);

  int sucursalesCumplen = 0;

  for (int s = 1; s <= sucursales; s++) {
    print("\n--- Sucursal #$s ---");

    stdout.write("Código de la sucursal (2 dígitos): ");
    String codSucursal = stdin.readLineSync()!;

    stdout.write("Monto esperado de venta: ");
    double montoEsperado = double.parse(stdin.readLineSync()!);

    stdout.write("Cantidad de puntos de venta: ");
    int puntos = int.parse(stdin.readLineSync()!);

    double totalSucursal = 0;
    double maxComisionPV = 0;
    String codigoPVMaxComision = '';

    for (int p = 1; p <= puntos; p++) {
      print("\n--- Punto de venta #$p ---");

      stdout.write("Código del punto de venta (4 dígitos): ");
      String codPV = stdin.readLineSync()!;

      double montoPV = 0;
      int menorProducto = 1;
      int menorUnidades = 0;

      for (int prod = 1; prod <= 3; prod++) {
        stdout.write("Unidades vendidas del producto $prod: ");
        int unidades = int.parse(stdin.readLineSync()!);
        montoPV += unidades * 100; // asumimos PVP = 100 por simplicidad

        if (prod == 1 || unidades < menorUnidades) {
          menorUnidades = unidades;
          menorProducto = prod;
        }
      }

      double comision = montoPV * 0.10;
      if (comision > maxComisionPV) {
        maxComisionPV = comision;
        codigoPVMaxComision = codPV;
      }

      totalSucursal += montoPV;

      print("\nResultado Punto de Venta $codPV:");
      print("Unidades vendidas totales: ${montoPV / 100}");
      print("Monto neto de venta: $montoPV");
      print("Comisión a vendedores: $comision");
      print("Producto con menos unidades vendidas: $menorProducto");
    }

    double porcentaje = (totalSucursal / montoEsperado) * 100;
    if (porcentaje >= 100) sucursalesCumplen++;

    print("\nResultado Sucursal $codSucursal:");
    print("Monto total vendido: $totalSucursal");
    print("Porcentaje alcanzado: ${porcentaje.toStringAsFixed(2)}%");
    print("Punto de venta que más pagó comisión: $codigoPVMaxComision ($maxComisionPV)");
  }

  double porcentajeSucursales = (sucursalesCumplen / sucursales) * 100;
  print("\nPorcentaje de sucursales que alcanzaron el monto esperado: ${porcentajeSucursales.toStringAsFixed(2)}%");

  print("\n=====================\n");
}
