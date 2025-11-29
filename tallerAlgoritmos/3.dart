// 3. Un vendedor recibe un sueldo base, más un 10% extra por comisiones de sus ventas. El vendedor desea saber cuánto dinero obtendrá por concepto de comisiones por las tres ventas realizadas y el total con sueldo base.
void main() {
  double sueldoBase = 1200;
  double venta1 = 300;
  double venta2 = 450;
  double venta3 = 500;
  double comision = (venta1 + venta2 + venta3) * 0.10;
  double total = sueldoBase + comision;
  print("Comisiones: $comision");
  print("Total a recibir: $total");
}
