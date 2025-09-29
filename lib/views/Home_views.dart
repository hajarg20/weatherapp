import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weatherapp/cubits/get_weather_cuibt/get_weather_cubit.dart';
import 'package:weatherapp/cubits/get_weather_cuibt/get_weather_state.dart';
import 'package:weatherapp/views/search_view.dart';
import 'package:weatherapp/widgets/no_weather_body.dart';
import 'package:weatherapp/widgets/weather_info_body.dart';
import 'package:weatherapp/main.dart'; // Import the file where getThemeColor is defined

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetWeatherCubit, weatherState>(
      builder: (context, state) {
        MaterialColor appBarColor = Colors.blue; // Default color
        if (state is weatherLoadedState) {
          // Get the color based on weather condition
          appBarColor = getThemeColor(state.weatherModel.weathercondition);
        }

        return Scaffold(
          appBar: AppBar(
            actions: [
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SearchView()),
                  );
                },
                icon: Icon(Icons.search, size: 30, color: Colors.white),
              ),
            ],
            backgroundColor: appBarColor, // Use the dynamic color
            title: Text(
              'weather app',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          body: _buildBody(state),
        );
      },
    );
  }

  Widget _buildBody(weatherState state) {
    if (state is WeatherIntialState) {
      return NoWeatherBody();
    } else if (state is weatherLoadedState) {
      return WeatherInfoBody(weather: state.weatherModel);
    } else if (state is weatherFailureState) {
      return Center(child: Text(state.errorMessage));
    } else {
      return Text('oops something went wrong');
    }
  }
}
