import 'fly_behavior.dart';

class FlyWithNoWings implements FlyBehavior {
  @override
  void fly() {
    print(' << I cannot fly >> ');
  }
}
