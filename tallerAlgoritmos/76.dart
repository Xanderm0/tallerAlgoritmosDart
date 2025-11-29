/*


En este ejercicio hay que pedir varios autos con su velocidad y el tiempo que
estuvieron moviéndose. Con eso se calcula la distancia = velocidad * tiempo.
Al final se debe mostrar:
- La mayor distancia y la menor
- La distancia promedio
- La velocidad mayor y la menor
- El promedio de velocidades
- El mayor tiempo y el menor tiempo
*/

import 'dart:io';

void main() {
  print("=== Registro de Automóviles ===");

  stdout.write("Cuántos autos quiere ingresar: ");
  int n = int.parse(stdin.readLineSync()!);

  double? distMayor;
  double? distMenor;
  double sumaDistancias = 0;

  double? velMayor;
  double? velMenor;
  double sumaVelocidades = 0;

  double? tiempoMayor;
  double? tiempoMenor;

  for (int i = 1; i <= n; i++) {
    print("\n--- Auto #$i ---");

    stdout.write("Velocidad (m/s): ");
    double vel = double.parse(stdin.readLineSync()!);

    stdout.write("Tiempo (s): ");
    double tiempo = double.parse(stdin.readLineSync()!);

    double distancia = vel * tiempo;

    // Mayores y menores distancias
    if (distMayor == null || distancia > distMayor!) distMayor = distancia;
    if (distMenor == null || distancia < distMenor!) distMenor = distancia;

    sumaDistancias += distancia;

    // Velocidad mayor y menor
    if (velMayor == null || vel > velMayor!) velMayor = vel;
    if (velMenor == null || vel < velMenor!) velMenor = vel;

    sumaVelocidades += vel;

    // Tiempos mayor y menor
    if (tiempoMayor == null || tiempo > tiempoMayor!) tiempoMayor = tiempo;
    if (tiempoMenor == null || tiempo < tiempoMenor!) tiempoMenor = tiempo;
  }

  print("\n=== RESULTADOS ===");

  print("Mayor distancia: ${distMayor!.toStringAsFixed(2)} m");
  print("Menor distancia: ${distMenor!.toStringAsFixed(2)} m");
  print("Distancia promedio: ${(sumaDistancias / n).toStringAsFixed(2)} m");

  print("\nVelocidad mayor: ${velMayor!.toStringAsFixed(2)} m/s");
  print("Velocidad menor: ${velMenor!.toStringAsFixed(2)} m/s");
  print("Velocidad promedio: ${(sumaVelocidades / n).toStringAsFixed(2)} m/s");

  print("\nTiempo mayor: ${tiempoMayor!.toStringAsFixed(2)} s");
  print("Tiempo menor: ${tiempoMenor!.toStringAsFixed(2)} s");

  print("\n=====================\n");
}
