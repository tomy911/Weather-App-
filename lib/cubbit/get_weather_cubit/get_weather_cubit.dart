import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubbit/get_weather_cubit/WetherState.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/service/weather_service.dart';

class GetWeatherCubit extends Cubit<WeatherState> {
  GetWeatherCubit() : super(WeatherInit());
  WeatherModel? weatherModel;
  getWether({required String city}) async {
    try {
      // ignore: unused_local_variable
      weatherModel = await WeatherService().getWeather(city: city);
      emit(WeatherLoaded());
    } catch (e) {
      emit(WeatherFalier());
    }
  }
}
