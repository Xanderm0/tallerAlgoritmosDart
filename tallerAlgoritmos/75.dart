/*


En este ejercicio piden leer varios productos con su precio y cantidad.
Por cada producto se calcula el total = precio * cantidad.
Al final hay que mostrar:
- El total mayor y el total menor
- El total general de todos los productos
- El promedio de los totales
- El precio más alto y el más bajo
- El promedio de precios
*/

import 'dart:io';

void main() {
  print("=== Registro de Productos ===");

  stdout.write("Cuántos productos quiere ingresar: ");
  int n = int.parse(stdin.readLineSync()!);

  double? totalMayor;
  double? totalMenor;
  double sumaTotales = 0;

  double? precioMayor;
  double? precioMenor;
  double sumaPrecios = 0;

  for (int i = 1; i <= n; i++) {
    print("\n--- Producto #$i ---");

    stdout.write("Precio: ");
    double precio = double.parse(stdin.readLineSync()!);

    stdout.write("Cantidad: ");
    int cantidad = int.parse(stdin.readLineSync()!);

    double total = precio * cantidad;

    // Totales mayor/menor
    if (totalMayor == null || total > totalMayor!) totalMayor = total;
    if (totalMenor == null || total < totalMenor!) totalMenor = total;

    sumaTotales += total;

    // Precios mayor/menor
    if (precioMayor == null || precio > precioMayor!) precioMayor = precio;
    if (precioMenor == null || precio < precioMenor!) precioMenor = precio;

    sumaPrecios += precio;
  }

  print("\n=== RESULTADOS ===");

  print("Total mayor: ${totalMayor!.toStringAsFixed(2)}");
  print("Total menor: ${totalMenor!.toStringAsFixed(2)}");
  print("Total general: ${sumaTotales.toStringAsFixed(2)}");
  print("Promedio de totales: ${(sumaTotales / n).toStringAsFixed(2)}");

  print("\nPrecio mayor: ${precioMayor!.toStringAsFixed(2)}");
  print("Precio menor: ${precioMenor!.toStringAsFixed(2)}");
  print("Precio promedio: ${(sumaPrecios / n).toStringAsFixed(2)}");

  print("\n=====================\n");
}
