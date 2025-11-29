/*
La empresa quiere controlar ventas y comisiones por estado, ciudad y canales de comercialización.
Cada ciudad tiene vendedores de tienda (10% comision) y de calle (15%). Cada vendedor tiene
un total de unidades vendidas y el monto total. El programa debe:
- Por ciudad: código, nombre, unidades vendidas totales, monto bruto, comisión tienda, comisión calle,
  canal con mayor monto neto, vendedor con menos unidades.
- Por estado: código, nombre, monto neto vendido, porcentaje de ciudades que no alcanzaron la meta,
  cantidad de ciudades que obtuvieron 40%-60% más de lo esperado.
*/

import 'dart:io';

void main() {
  print("=== Control de Ventas por Estados y Ciudades ===");

  stdout.write("Cantidad de estados: ");
  int estados = int.parse(stdin.readLineSync()!);

  for (int e = 1; e <= estados; e++) {
    print("\n--- Estado #$e ---");

    stdout.write("Código del estado: ");
    String codEstado = stdin.readLineSync()!;

    stdout.write("Nombre del estado: ");
    String nombreEstado = stdin.readLineSync()!;

    stdout.write("Cantidad de ciudades en el estado: ");
    int ciudades = int.parse(stdin.readLineSync()!);

    double montoTotalEstado = 0;
    int ciudadesNoCumplen = 0;
    int ciudadesSobreMeta = 0;

    for (int c = 1; c <= ciudades; c++) {
      print("\nCiudad #$c");

      stdout.write("Código de la ciudad: ");
      String codCiudad = stdin.readLineSync()!;

      stdout.write("Nombre de la ciudad: ");
      String nombreCiudad = stdin.readLineSync()!;

      stdout.write("Cantidad de vendedores en esta ciudad: ");
      int vendedores = int.parse(stdin.readLineSync()!);

      double montoBrutoCiudad = 0;
      double comisionTienda = 0;
      double comisionCalle = 0;

      int totalUnidades = 0;
      String vendedorMenosUnidades = '';
      int unidadesMenos = -1;

      double canalMayorMonto = 0;
      String codigoCanalMayor = '';

      for (int v = 1; v <= vendedores; v++) {
        print("\nVendedor #$v");

        stdout.write("Código del vendedor: ");
        String codVendedor = stdin.readLineSync()!;

        stdout.write("Tipo de vendedor (11=tieda, 12=calle): ");
        int tipo = int.parse(stdin.readLineSync()!);

        stdout.write("Unidades vendidas: ");
        int unidades = int.parse(stdin.readLineSync()!);

        stdout.write("Monto total de la venta: ");
        double monto = double.parse(stdin.readLineSync()!);

        montoBrutoCiudad += monto;
        totalUnidades += unidades;

        if (tipo == 11) comisionTienda += monto * 0.10;
        if (tipo == 12) comisionCalle += monto * 0.15;

        if (unidadesMenos == -1 || unidades < unidadesMenos) {
          unidadesMenos = unidades;
          vendedorMenosUnidades = codVendedor;
        }

        if (monto > canalMayorMonto) {
          canalMayorMonto = monto;
          codigoCanalMayor = codVendedor;
        }
      }

      print("\nResultados Ciudad $nombreCiudad ($codCiudad):");
      print("Unidades vendidas totales: $totalUnidades");
      print("Monto bruto: $montoBrutoCiudad");
      print("Comisión vendedores tienda: $comisionTienda");
      print("Comisión vendedores calle: $comisionCalle");
      print("Canal de comercialización con mayor monto neto: $codigoCanalMayor ($canalMayorMonto)");
      print("Vendedor con menos unidades: $vendedorMenosUnidades ($unidadesMenos unidades)");

      montoTotalEstado += montoBrutoCiudad;

      // Suponemos que meta = 1000 por ciudad para el ejemplo
      double meta = 1000;
      if (montoBrutoCiudad < meta) ciudadesNoCumplen++;
      if (montoBrutoCiudad > meta * 1.4 && montoBrutoCiudad <= meta * 1.6) ciudadesSobreMeta++;
    }

    double porcentajeNoCumplen = (ciudadesNoCumplen / ciudades) * 100;

    print("\nResumen Estado $nombreEstado ($codEstado):");
    print("Monto total vendido: $montoTotalEstado");
    print("Porcentaje de ciudades que no alcanzaron la meta: ${porcentajeNoCumplen.toStringAsFixed(2)}%");
    print("Cantidad de ciudades con 40%-60% sobre la meta: $ciudadesSobreMeta");
  }

  print("\n=====================\n");
}
