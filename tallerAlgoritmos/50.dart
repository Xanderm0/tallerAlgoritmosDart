/*
50. Calcular la suma de todos los números pares entre 97 y 1003.
Resultado esperado: 249150
*/

void main() {
  int suma = 0;

  for (int i = 97; i <= 1003; i++) {
    if (i % 2 == 0) {
      suma += i;
    }
  }

  print("Suma total = $suma");
}
