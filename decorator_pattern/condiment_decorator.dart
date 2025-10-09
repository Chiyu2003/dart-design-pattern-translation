import 'beverage.dart';

abstract class CondimentDecorator extends Beverage {
  final Beverage beverage;
  String getDescription();

  CondimentDecorator({required this.beverage});
}
