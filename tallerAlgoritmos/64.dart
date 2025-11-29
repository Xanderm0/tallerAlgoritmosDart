/*
64. Serie 1 + 1/2 + 1/4 + 1/8 + ...
Sumar términos hasta que la suma sea lo más cercana a 1.99.
Imprimir número de términos y suma obtenida.
*/

void main() {
  double suma = 0;
  double termino = 1;
  int n = 0;

  while (suma < 1.99) {
    suma += termino;
    termino /= 2;
    n++;
  }

  print("Términos: $n");
  print("Suma: $suma");
}
