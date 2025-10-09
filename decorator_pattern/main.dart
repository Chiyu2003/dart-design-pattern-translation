import 'beverage.dart';
import 'mocha.dart';
import 'expresso.dart';

void main() {
  Beverage beverage = Expresso();
  print(beverage.getDescription());

  beverage = Mocha(beverage: beverage);
  print("${beverage.getDescription()} : ${beverage.cost()}");

  beverage = Mocha(beverage: beverage);
  print("${beverage.getDescription()} : ${beverage.cost()}");
}
