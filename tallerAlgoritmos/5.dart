// 5. Calificación final: 55% del promedio de parciales, 30% del examen final y 15% del trabajo final.
void main() {
  double p1 = 80;
  double p2 = 90;
  double p3 = 85;
  double examenFinal = 88;
  double trabajoFinal = 92;
  double promedioParciales = (p1 + p2 + p3) / 3;
  double calFinal = (promedioParciales * 0.55) + (examenFinal * 0.30) + (trabajoFinal * 0.15);
  print("Calificación final: $calFinal");
}
