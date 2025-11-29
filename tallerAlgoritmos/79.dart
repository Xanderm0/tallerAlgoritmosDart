/*


Esta librería quiere controlar los autores y sus libros. Cada libro tiene código,
género y cantidad de páginas. Hay que calcular por autor:
- Total de páginas escritas
- Libro con más páginas y su cantidad
En general:
- Porcentaje de libros de ciencia ficción
- Cantidad de libros de ciencia ficción y romance
- Autor con más libros escritos
*/

import 'dart:io';

void main() {
  print("=== Control de Autores y Libros ===");

  stdout.write("Cantidad de autores: ");
  int autores = int.parse(stdin.readLineSync()!);

  int totalLibros = 0;
  int totalCienciaFiccion = 0;
  int totalRomance = 0;

  String autorMayorLibros = '';
  int mayorCantidadLibros = 0;

  for (int a = 1; a <= autores; a++) {
    print("\n--- Autor #$a ---");

    stdout.write("Apellido del autor: ");
    String apellido = stdin.readLineSync()!;

    stdout.write("Cantidad de libros del autor: ");
    int numLibros = int.parse(stdin.readLineSync()!);

    int totalPaginasAutor = 0;
    int libroMayorPaginas = 0;
    int paginasLibroMayor = 0;

    for (int l = 1; l <= numLibros; l++) {
      print("\nLibro #$l");

      stdout.write("Código del libro: ");
      String cod = stdin.readLineSync()!;

      stdout.write("Género (ciencia ficcion, romance, accion, terror, novela, autoayuda, academico): ");
      String genero = stdin.readLineSync()!.toLowerCase();

      stdout.write("Cantidad de páginas: ");
      int paginas = int.parse(stdin.readLineSync()!);

      totalPaginasAutor += paginas;

      if (paginas > paginasLibroMayor) {
        paginasLibroMayor = paginas;
        libroMayorPaginas = l;
      }

      if (genero == 'ciencia ficcion') totalCienciaFiccion++;
      if (genero == 'romance') totalRomance++;
    }

    print("\nResumen Autor $apellido:");
    print("Total de páginas escritas: $totalPaginasAutor");
    print("Libro con más páginas: Libro #$libroMayorPaginas ($paginasLibroMayor páginas)");

    if (numLibros > mayorCantidadLibros) {
      mayorCantidadLibros = numLibros;
      autorMayorLibros = apellido;
    }

    totalLibros += numLibros;
  }

  double porcentajeCienciaFiccion = (totalLibros > 0) ? (totalCienciaFiccion * 100 / totalLibros) : 0;

  print("\n=== RESULTADOS GENERALES ===");
  print("Porcentaje de libros de ciencia ficción: ${porcentajeCienciaFiccion.toStringAsFixed(2)}%");
  print("Cantidad de libros de ciencia ficción: $totalCienciaFiccion");
  print("Cantidad de libros de romance: $totalRomance");
  print("Autor con mayor cantidad de libros: $autorMayorLibros ($mayorCantidadLibros libros)");

  print("\n=====================\n");
}
