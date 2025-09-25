import 'duck_model.dart';
import 'fly_with_rocket.dart';
import 'mute_quack.dart';

class SimDuck extends Duck {
  SimDuck() : super(FlyWithRocket(), MuteQuack());

  @override
  void display() {
    print("I'm a simulated duck");
  }
}
