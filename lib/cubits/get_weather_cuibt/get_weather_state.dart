import 'package:weatherapp/models/weather_model.dart';

class weatherState {}

class WeatherIntialState extends weatherState {}

class weatherLoadedState extends weatherState {
  final WeatherModel weatherModel;

  weatherLoadedState(this.weatherModel);
}

class weatherFailureState extends weatherState {
  final String errorMessage;
  weatherFailureState({required this.errorMessage});
}
