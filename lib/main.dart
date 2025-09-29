import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weatherapp/views/home_views.dart'; // خلي الاسم موحد وصغير
import 'package:weatherapp/cubits/get_weather_cuibt/get_weather_cubit.dart';
import 'package:weatherapp/cubits/get_weather_cuibt/get_weather_state.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetWeatherCubit(),
      child: BlocBuilder<GetWeatherCubit, weatherState>(
        builder: (context, state) {
          final cubit = BlocProvider.of<GetWeatherCubit>(context);

          return MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              primaryColor: getThemeColor(cubit.weatherModel?.weathercondition),
            ),
            home: const HomeScreen(),
          );
        },
      ),
    );
  }
}

MaterialColor getThemeColor(String? condition) {
  if (condition == null) {
    return Colors.blue;
  }
  switch (condition.toLowerCase()) {
    case 'sunny':
      return Colors.orange;
    case 'clear':
      return Colors.blue;
    case 'rainy':
      return Colors.indigo;
    case 'snow':
      return Colors.blueGrey;
    default:
      return Colors.blue;
  }
}
