import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/features/weather/cubit/weather_cubit.dart';
import 'package:news_app/features/weather/cubit/weather_states.dart';

class WeatherView extends StatelessWidget {
  const WeatherView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFFEEF1FF),
        elevation: 0,
        toolbarHeight: 90.h,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Good Morning,',
              style: TextStyle(color: Colors.grey[600], fontSize: 13.sp),
            ),
            Text(
              'Ahmed Saber',
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 15.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Sun 9 April, 2023',
              style: TextStyle(
                color: Colors.black,
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 24.w),
            child: Row(
              children: [
                Icon(Icons.wb_sunny, color: Colors.orange, size: 28.r),
                SizedBox(width: 8.w),
                Text(
                  'Sunny 32°C',
                  style: TextStyle(
                    color: Colors.grey[700],
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: BlocBuilder<WeatherCubit, WeatherStates>(
        builder: (context, state) {
          if (state is WeatherLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is WeatherSuccess) {
            final model = state.responseModel;
            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 32.h),
                  Text(
                    '${model.name} - ${model.sys?.country}',
                    style: TextStyle(
                      fontSize: 32.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${model.main?.temp?.toStringAsFixed(0)}',
                        style: TextStyle(
                          fontSize: 80.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Icon(
                        Icons.wb_sunny,
                        color: Colors.yellow[700],
                        size: 100.r,
                      ),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    '${model.weather?.first.main} - ${model.weather?.first.description}',
                    style: TextStyle(
                      fontSize: 32.sp,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Feels like ${model.main?.feelsLike?.toStringAsFixed(0)}',
                    style: TextStyle(
                      fontSize: 18.sp,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 60.h),
                  Row(
                    children: [
                      Expanded(
                        child: _buildWeatherDetail(
                          Icons.thermostat_outlined,
                          '${model.main?.tempMax?.toStringAsFixed(0)}°',
                          'Fahrenheit',
                        ),
                      ),
                      Expanded(
                        child: _buildWeatherDetail(
                          Icons.air,
                          '${model.wind?.speed?.toStringAsFixed(0)} mp/h',
                          'Pressure',
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 40.h),
                  Row(
                    children: [
                      Expanded(
                        child: _buildWeatherDetail(
                          Icons.wb_sunny_outlined,
                          '0.2',
                          'UV Index',
                        ),
                      ),
                      Expanded(
                        child: _buildWeatherDetail(
                          Icons.opacity,
                          '${model.main?.humidity}%',
                          'Humidity',
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 60.h),
                  Center(
                    child: SizedBox(
                      width: 240.w,
                      height: 56.h,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2E59D1),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(28.r),
                          ),
                          elevation: 0,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Change Location',
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(width: 8.w),
                            Icon(Icons.location_on, size: 20.r),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 40.h),
                ],
              ),
            );
          } else if (state is WeatherError) {
            return Center(child: Text(state.error));
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildWeatherDetail(IconData icon, String value, String label) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF2E59D1), size: 48.r),
        SizedBox(width: 16.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF2E59D1),
              ),
            ),
            Text(
              label,
              style: TextStyle(
                fontSize: 14.sp,
                color: Colors.grey[500],
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
