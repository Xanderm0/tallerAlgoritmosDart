// 6. Un maestro desea saber qué porcentaje de hombres y mujeres hay en un grupo de estudiantes.
void main() {
  int hombres = 12;
  int mujeres = 18;
  int total = hombres + mujeres;
  double porcentajeH = hombres * 100 / total;
  double porcentajeM = mujeres * 100 / total;
  print("Porcentaje hombres: $porcentajeH%");
  print("Porcentaje mujeres: $porcentajeM%");
}
