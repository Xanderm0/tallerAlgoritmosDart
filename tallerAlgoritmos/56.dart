// 56. División entera mediante restas sucesivas.

void main() {
  int a = 23;
  int b = 4;

  int cociente = 0;
  int resto = a;

  while (resto >= b) {
    resto -= b;
    cociente++;
  }

  print("Cociente = $cociente");
  print("Resto = $resto");
}
