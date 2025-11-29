// 8. Calcular el área de un triángulo con la fórmula √p(p-a)(p-b)(p-c) donde p = (a+b+c)/2
import 'dart:math';

void main() {
  double a = 5;
  double b = 6;
  double c = 7;
  double p = (a + b + c) / 2;
  double area = sqrt(p * (p - a) * (p - b) * (p - c));
  print("Área del triángulo: $area");
}
