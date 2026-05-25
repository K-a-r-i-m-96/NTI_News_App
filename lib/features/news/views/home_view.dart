import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/features/news/cubit/headlines/headlines_cubit.dart';
import 'package:news_app/features/news/cubit/headlines/headlines_states.dart';
import 'package:news_app/features/news/views/widgets/news_item_builder.dart';
import 'package:news_app/features/weather/cubit/weather_cubit.dart';
import 'package:news_app/features/weather/cubit/weather_states.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final ValueNotifier<int> _sliderIndex = ValueNotifier<int>(0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        toolbarHeight: 80.h,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Good Morning,',
              style: TextStyle(color: Colors.grey, fontSize: 14.sp),
            ),
            Text(
              'Ahmed Saber',
              style: TextStyle(
                color: Colors.black,
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Sun 9 April, 2023',
              style: TextStyle(
                color: Colors.black,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        actions: [
          BlocBuilder<WeatherCubit, WeatherStates>(
            builder: (context, state) {
              if (state is WeatherSuccess) {
                return Padding(
                  padding: EdgeInsets.only(right: 24.w),
                  child: Row(
                    children: [
                      Icon(Icons.wb_sunny, color: Colors.orange, size: 24.r),
                      SizedBox(width: 8.w),
                      Text(
                        'Sunny ${state.responseModel.main?.temp?.toStringAsFixed(0)}°C',
                        style: TextStyle(color: Colors.black, fontSize: 14.sp),
                      ),
                    ],
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
      body: BlocBuilder<HeadlinesCubit, TopHeadlinesStates>(
        builder: (context, state) {
          final cubit = HeadlinesCubit.get(context);
          return RefreshIndicator(
            onRefresh: () async => cubit.fetchArticles(),
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 16.h),
                  if (state is TopHeadlinesSuccessState &&
                      state.responseModel.articles!.isNotEmpty)
                    _buildFeaturedSlider(context, state.responseModel.articles!)
                  else if (state is TopHeadlinesLoadingState)
                    Container(
                      height: 200.h,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: const Center(child: CircularProgressIndicator()),
                    ),
                  SizedBox(height: 24.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Most Popular',
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          'See More',
                          style: TextStyle(
                            color: const Color(0xFF1B4E8D),
                            fontSize: 14.sp,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16.h),
                  if (state is TopHeadlinesSuccessState)
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 16.w,
                        mainAxisSpacing: 16.h,
                        childAspectRatio: 0.75,
                      ),
                      itemCount:
                          (state.responseModel.articles!.length - 5).clamp(0, 4),
                      itemBuilder: (context, index) {
                        return NewsItemBuilder(
                          isFirstItem: false,
                          articleModel: state.responseModel.articles![index + 5],
                        );
                      },
                    ),
                  SizedBox(height: 100.h),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFeaturedSlider(BuildContext context, List<dynamic> articles) {
    final displayArticles = articles.take(5).toList();
    return Column(
      children: [
        CarouselSlider.builder(
          itemCount: displayArticles.length,
          itemBuilder: (context, index, realIndex) {
            final article = displayArticles[index];
            return NewsItemBuilder(
              isFirstItem: true,
              articleModel: article,
            );
          },
          options: CarouselOptions(
            height: 330.h,
            viewportFraction: 1.0,
            enlargeCenterPage: false,
            autoPlay: true,
            onPageChanged: (index, reason) {
              _sliderIndex.value = index;
            },
          ),
        ),
        SizedBox(height: 12.h),
        ValueListenableBuilder<int>(
          valueListenable: _sliderIndex,
          builder: (context, value, child) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                displayArticles.length,
                (index) => Container(
                  width: 8.r,
                  height: 8.r,
                  margin: EdgeInsets.symmetric(horizontal: 4.w),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: value == index
                        ? const Color(0xFF1B4E8D)
                        : Colors.grey[300],
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
