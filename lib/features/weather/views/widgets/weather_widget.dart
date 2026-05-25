import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/features/weather/cubit/weather_cubit.dart';
import 'package:news_app/features/weather/cubit/weather_states.dart';

class WeatherWidget extends StatelessWidget {
  const WeatherWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WeatherCubit, WeatherStates>(
      builder: (context, state) {
        if (state is WeatherLoading) {
          return Container(
            height: 100.h,
            margin: EdgeInsets.symmetric(horizontal: 24.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
            ),
            child: const Center(child: CircularProgressIndicator()),
          );
        } else if (state is WeatherError) {
          return const SizedBox.shrink();
        } else if (state is WeatherSuccess) {
          final model = state.responseModel;
          return Container(
            margin: EdgeInsets.symmetric(horizontal: 24.w),
            padding: EdgeInsets.all(16.r),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Theme.of(context).primaryColor,
                  Theme.of(context).primaryColor.withValues(alpha: 0.8),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16.r),
              boxShadow: [
                BoxShadow(
                  color: Theme.of(context).primaryColor.withValues(alpha: 0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      model.name ?? 'Unknown',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      model.weather?.first.description ?? '',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.8),
                        fontSize: 14.sp,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    if (model.main?.temp != null)
                      Text(
                        '${model.main!.temp!.toStringAsFixed(1)}°C',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 32.sp,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    SizedBox(width: 8.w),
                    _getWeatherIcon(model.weather?.first.main ?? ''),
                  ],
                ),
              ],
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  Widget _getWeatherIcon(String condition) {
    IconData icon;
    switch (condition.toLowerCase()) {
      case 'clouds':
        icon = Icons.cloud_outlined;
        break;
      case 'clear':
        icon = Icons.wb_sunny_outlined;
        break;
      case 'rain':
        icon = Icons.beach_access_outlined;
        break;
      default:
        icon = Icons.wb_cloudy_outlined;
    }
    return Icon(icon, color: Colors.white, size: 40.r);
  }
}
