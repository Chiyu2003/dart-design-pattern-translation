import 'fly_behavior.dart';

abstract class Duck {
  FlyBehavior flyBehavior;

  Duck(this.flyBehavior);

  void performFlyBehavior() {
    flyBehavior.fly();
  }

  void setFlyBehavior(FlyBehavior flyBehavior) {
    this.flyBehavior = flyBehavior;
  }
}
