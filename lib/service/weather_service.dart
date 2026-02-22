import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:weather_app/models/weather_model.dart';

class WeatherService {
  final Dio dio = Dio();
  Future<WeatherModel> getWeather({required String city}) async {
    try {
      Response response = await dio.get(
        'https://api.weatherapi.com/v1/forecast.json?key=b68c93cf984042569de211758260102&q=$city',
      );
      WeatherModel weatherModel = WeatherModel.fromJson(response.data);
      return weatherModel;
    } on DioException catch (e) {
      String eMessage =
          e.response?.data['error']['message'] ??
          'oops there is an error , try later';
      throw Exception(eMessage);
    } catch (e) {
      log(e.toString());
      throw Exception('oops there is an error , try later');
    }
  }
}
