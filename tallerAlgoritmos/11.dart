// Se conoce de un trabajador su nombre, horas normales, pago por hora,
// horas extras y porcentajes de deducciones.
// Calcular asignaciones, deducciones y sueldo neto.

void main() {
  String nombre = "Carlos";
  double horasNormales = 40;
  double pagoHora = 50;
  double horasExtras = 5;

  // Sueldos base y extra
  double sueldoBase = horasNormales * pagoHora;
  double pagoExtra = horasExtras * (pagoHora * 1.25);

  // Asignaciones
  double asignacionAcademica = 25000;
  double asignacionHijos = 17300 * 2;
  double primaHogar = 18000;

  double totalAsignaciones =
      pagoExtra + asignacionAcademica + asignacionHijos + primaHogar;

  // Deducciones (aplicadas al sueldo ganado: base + extra)
  double sueldoGanado = sueldoBase + pagoExtra;

  double paroForzoso = sueldoGanado * 0.05;
  double politicaHab = sueldoGanado * 0.02;
  double cajaAhorro = sueldoGanado * 0.07;

  double totalDeducciones = paroForzoso + politicaHab + cajaAhorro;

  // Sueldo neto
  double sueldoNeto = sueldoGanado + asignacionAcademica + asignacionHijos + primaHogar - totalDeducciones;

  print("Trabajador: $nombre");
  print("Asignaciones: $totalAsignaciones");
  print("Deducciones: $totalDeducciones");
  print("Sueldo neto: $sueldoNeto");
}
