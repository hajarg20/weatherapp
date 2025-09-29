import 'dart:developer';
import 'package:weatherapp/models/weather_model.dart';
import 'package:dio/dio.dart';

class WeatherService {
  final Dio dio;
  final String baseUrl = 'https://api.weatherapi.com/v1';
  final String apiKey = 'c278e75e8a9446088b5115636242512';

  WeatherService(this.dio);

  Future<WeatherModel> getCurrentWeather({required String cityName}) async {
    try {
      if (cityName.trim().isEmpty) {
        throw Exception('City name cannot be empty');
      }

      Response response = await dio.get(
        '$baseUrl/forecast.json',
        queryParameters: {'key': apiKey, 'q': cityName, 'days': 1},
      );

      log("Status: ${response.statusCode}");
      log("Data: ${response.data}");

      if (response.statusCode == 200 &&
          response.data != null &&
          response.data['location'] != null &&
          response.data['forecast'] != null) {
        return WeatherModel.fromJson(response.data);
      } else {
        throw Exception('Unexpected response format from API');
      }
    } on DioException catch (e) {
      String errMessage = 'Something went wrong';

      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout ||
          e.type == DioExceptionType.sendTimeout) {
        errMessage = 'Connection timeout. Please try again.';
      } else if (e.type == DioExceptionType.badResponse) {
        errMessage =
            e.response?.data['error']?['message'] ??
            'Server error: ${e.response?.statusCode}';
      } else if (e.type == DioExceptionType.unknown) {
        errMessage = 'No internet connection';
      } else {
        errMessage = e.message ?? 'Unknown Dio error';
      }

      log("DioException: $errMessage");
      throw Exception(errMessage);
    } catch (e, s) {
      log("Generic Exception: $e\n$s");
      throw Exception('Failed to load weather data. Please try again later.');
    }
  }
}
