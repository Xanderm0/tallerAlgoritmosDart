// 9. Calcular el salario neto de un trabajador según horas trabajadas, precio por hora y descuento del 20%.
void main() {
  double horas = 40;
  double precioHora = 15;
  double sueldoBase = horas * precioHora;
  double descuento = sueldoBase * 0.20;
  double salarioNeto = sueldoBase - descuento;
  print("Salario neto: $salarioNeto");
}
