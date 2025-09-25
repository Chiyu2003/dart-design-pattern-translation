import 'fly_behavior.dart';
import 'quack_behavior.dart';

abstract class Duck {
  FlyBehavior flyBehavior;
  QuackBehavior quackBehavior;

  Duck(this.flyBehavior, this.quackBehavior);

  void display();

  void performFlyBehavior() {
    flyBehavior.fly();
  }

  void performQuackBehavior() {
    quackBehavior.quack();
  }

  void setFlyBehavior(FlyBehavior flyBehavior) {
    this.flyBehavior = flyBehavior;
  }

  void setQuackBehavior(QuackBehavior quackBehavior) {
    this.quackBehavior = quackBehavior;
  }
}
