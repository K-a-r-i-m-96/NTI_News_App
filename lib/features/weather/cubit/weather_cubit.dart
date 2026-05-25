import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/weather/cubit/weather_states.dart';
import 'package:news_app/features/weather/data/repo/weather_repo.dart';

class WeatherCubit extends Cubit<WeatherStates> {
  WeatherCubit() : super(WeatherInitial()) {
    fetchWeather();
  }
  static WeatherCubit get(BuildContext context) => BlocProvider.of(context);

  final WeatherRepo repo = WeatherRepo();
  Future<void> fetchWeather() async {
    emit(WeatherLoading());
    var result = await repo.fetchWeather();
    result.fold(
      (error) {
        emit(WeatherError(error));
      },
      (model) {
        emit(WeatherSuccess(model));
      },
    );
  }
}
