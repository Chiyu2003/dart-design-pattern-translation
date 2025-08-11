import 'subject.dart';
import 'observer.dart';

class WeatherData implements Subject {
  List<Observer> _observers = [];
  double _temperature = 0.0;
  double _humidity = 0.0;
  double _pressure = 0.0;

  @override
  void registerObserver(Observer observer) {
    _observers.add(observer);
  }

  @override
  void removeObserver(Observer observer) {
    _observers.remove(observer);
  }

  @override
  void notifyObservers() {
    for (var observer in _observers) {
      observer.update();
    }
  }

  void measurementsChanged() {
    notifyObservers();
  }

  void setMeasurements({
    required double temperature,
    required double humidity,
    required double pressure,
  }) {
    _temperature = temperature;
    _humidity = humidity;
    _pressure = pressure;
    measurementsChanged();
  }

  double get temperature => _temperature;
  double get humidity => _humidity;
  double get pressure => _pressure;
}
