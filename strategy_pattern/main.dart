import 'duck_model.dart';
import 'sim_duck.dart';
import 'fly_with_no_wings.dart';

void main() {
  Duck simDuck = SimDuck();
  simDuck.performFlyBehavior();
  simDuck.setFlyBehavior(FlyWithNoWings());
  simDuck.performFlyBehavior();
}
