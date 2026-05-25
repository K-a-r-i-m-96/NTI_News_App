import 'package:news_app/features/weather/data/models/weather_model.dart';

abstract class WeatherStates {}

class WeatherInitial extends WeatherStates {}

class WeatherLoading extends WeatherStates {}

class WeatherSuccess extends WeatherStates {
  final WeatherModel responseModel;
  WeatherSuccess(this.responseModel);
}

class WeatherError extends WeatherStates {
  final String error;
  WeatherError(this.error);
}
