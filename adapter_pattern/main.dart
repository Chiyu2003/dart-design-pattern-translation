import 'duck.dart';
import 'mallard_duck.dart';
import 'turkey_adapter.dart';
import 'wild_turkey.dart';

void main() {
  testDuckSystem();
}

void simulateDuck(Duck duck) {
  print("Duck Simulator:");
  duck.quack();
  duck.fly();
}

void testDuckSystem() {
  // 原本有很多地方都在使用 Duck
  List<Duck> ducks = [
    MallardDuck(),
    TurkeyAdapter(turkey: WildTurkey())
    // ... 很多其他 Duck
  ];

  for (Duck duck in ducks) {
    simulateDuck(duck);
  }
}
