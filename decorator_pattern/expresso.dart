import 'beverage.dart';

class Expresso extends Beverage {
  @override
  String description = "Expresso";

  @override
  double cost() {
    return 1.99;
  }
}
