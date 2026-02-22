import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubbit/get_weather_cubit/WetherState.dart';
import 'package:weather_app/cubbit/get_weather_cubit/get_weather_cubit.dart';
import 'package:weather_app/views/home_view.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetWeatherCubit(),
      child: Builder(
        builder: (context) {
          return BlocBuilder<GetWeatherCubit, WeatherState>(
            builder: (context, state) {
              return MaterialApp(
                debugShowCheckedModeBanner: false,
                home: HomeView(),
                theme: ThemeData(
                  appBarTheme: AppBarTheme(
                    backgroundColor: getColorTheme(
                      BlocProvider.of<GetWeatherCubit>(
                        context,
                      ).weatherModel?.weathercondition,
                    ),
                  ),
                  primarySwatch: Colors.amber,
                ),
              );
            },
          );
        },
      ),
    );
  }
}

MaterialColor getColorTheme(String? condition) {
  if (condition == null || condition.trim().isEmpty) {
    return Colors.blue; // default / fallback
  }
  final c = condition.toLowerCase();
  if (c.contains('sunny') || c.contains('clear')) {
    return Colors.orange;
  } else if (c.contains('cloud') || c.contains('overcast')) {
    return Colors.blueGrey;
  } else if (c.contains('fog') || c.contains('mist')) {
    return Colors.grey;
  } else if (c.contains('rain') ||
      c.contains('drizzle') ||
      c.contains('shower')) {
    return Colors.grey;
  } else if (c.contains('snow') ||
      c.contains('sleet') ||
      c.contains('ice') ||
      c.contains('freezing')) {
    return Colors.cyan;
  } else if (c.contains('thunder')) {
    return Colors.deepPurple;
  } else if (c.contains('blizzard') || c.contains('blowing')) {
    return Colors.indigo;
  } else
    return Colors.blue;
}
