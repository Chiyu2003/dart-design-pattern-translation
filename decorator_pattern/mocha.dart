// ignore_for_file: unused_import

import 'beverage.dart';
import 'condiment_decorator.dart';

class Mocha extends CondimentDecorator {
  Mocha(Beverage beverage) : super(beverage);

  @override
  String getDescription() {
    return beverage.getDescription() + ", Mocha";
  }

  @override
  double cost() {
    return beverage.cost() + .20;
  }
}
