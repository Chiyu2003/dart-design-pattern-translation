import 'weather_data.dart';
import 'observer.dart';

class CurrentConditionDisplay implements Observer {
  double _temperature = 0.0;
  double _humidity = 0.0;
  final WeatherData _weatherData;

  CurrentConditionDisplay(this._weatherData) {
    _weatherData.registerObserver(this);
  }

  @override
  void update() {
    _temperature = _weatherData.temperature;
    _humidity = _weatherData.humidity;
    display();
  }

  @override
  void display() {
    print('Current conditions: $_temperature°C and $_humidity% humidity');
  }
}
