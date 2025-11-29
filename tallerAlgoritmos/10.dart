// 10. Conversiones de divisas según la bolsa de Madrid del 25/08/1987.
void main() {
  double chelines = 150;
  double dracmas = 200;
  double pesetas = 5000;

  double pesetasDeChelines = chelines * 9.56871;
  double francosFrancesesDeDracmas = (dracmas * 0.88607) / 20.110;
  double dolares = pesetas / 122.499;
  double liras = pesetas / 9.289;

  print("Pesetas desde chelines: $pesetasDeChelines");
  print("Francos franceses desde dracmas: $francosFrancesesDeDracmas");
  print("Dólares desde pesetas: $dolares");
  print("Liras italianas desde pesetas: $liras");
}
