/*
48. Tabla de conversión:

Formulas:
C = 5(F - 32) / 9
R = F + 459.67
K = C + 273.15

Imprimir tablas según los siguientes rangos:
1) 28 a 54 ºF, intervalo 1 ºF
2) 450 a 950 ºF, intervalo 50 ºF
3) -50 a 250 ºF, intervalo 10 ºF
*/

void main() {
  print("Fahrenheit | Celsius | Kelvin | Rankine");
  print("---------------------------------------");

  // 1) de 28 a 54 F de 1 en 1
  for (int F = 28; F <= 54; F++) {
    double C = 5 * (F - 32) / 9;
    double R = F + 459.67;
    double K = C + 273.15;
    print("$F | ${C.toStringAsFixed(2)} | ${K.toStringAsFixed(2)} | ${R.toStringAsFixed(2)}");
  }

  print("\n---------------------------------------");

  // 2) de 450 a 950 F de 50 en 50
  for (int F = 450; F <= 950; F += 50) {
    double C = 5 * (F - 32) / 9;
    double R = F + 459.67;
    double K = C + 273.15;
    print("$F | ${C.toStringAsFixed(2)} | ${K.toStringAsFixed(2)} | ${R.toStringAsFixed(2)}");
  }

  print("\n---------------------------------------");

  // 3) de -50 a 250 F de 10 en 10
  for (int F = -50; F <= 250; F += 10) {
    double C = 5 * (F - 32) / 9;
    double R = F + 459.67;
    double K = C + 273.15;
    print("$F | ${C.toStringAsFixed(2)} | ${K.toStringAsFixed(2)} | ${R.toStringAsFixed(2)}");
  }
}
