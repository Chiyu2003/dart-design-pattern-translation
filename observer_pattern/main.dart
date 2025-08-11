// ignore_for_file: unused_local_variable

import 'current_condition_display.dart';
import 'weather_data.dart';

void main() {
  final WeatherData weatherData = WeatherData();
  final CurrentConditionDisplay conditionDisplay =
      CurrentConditionDisplay(weatherData);
  weatherData.setMeasurements(
      temperature: 25.0, humidity: 60.0, pressure: 1013.0);
  weatherData.setMeasurements(
      temperature: 30.0, humidity: 70.0, pressure: 1012.0);
  weatherData.setMeasurements(
      temperature: 22.0, humidity: 65.0, pressure: 1011.0);
}
