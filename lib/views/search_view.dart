import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weatherapp/cubits/get_weather_cuibt/get_weather_cubit.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrangeAccent,
        title: Text(
          'search a city',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Center(
          child: TextField(
            onSubmitted: (value) async {
              if (value.trim().isEmpty) return;

              var getweathercubit = BlocProvider.of<GetWeatherCubit>(context);
              try {
                await getweathercubit.getweather(cityName: value);
                Navigator.pop(context);
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Failed to get weather: $e')),
                );
              }
            },
            decoration: InputDecoration(
              label: Text('search'),
              suffixIcon: Icon(Icons.search, color: Colors.deepOrangeAccent),
              hintText: 'enter city name',
              border: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.deepOrangeAccent),
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 32,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
