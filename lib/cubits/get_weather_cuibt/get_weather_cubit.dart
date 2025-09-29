import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weatherapp/cubits/get_weather_cuibt/get_weather_state.dart';
import 'package:weatherapp/models/weather_model.dart';
import 'package:weatherapp/services/weather_service.dart';

class GetWeatherCubit extends Cubit<weatherState> {
  GetWeatherCubit() : super(WeatherIntialState());
  WeatherModel? weatherModel;

  getweather({required String cityName}) async {
    try {
      emit(WeatherIntialState());
      weatherModel = await WeatherService(
        Dio(),
      ).getCurrentWeather(cityName: cityName);
      emit(weatherLoadedState(weatherModel!));
    } catch (e) {
      emit(
        weatherFailureState(
          errorMessage: "Failed to fetch weather data: ${e.toString()}",
        ),
      );
    }
  }
}
