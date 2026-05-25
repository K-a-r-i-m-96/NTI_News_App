import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_app/core/cache/cache_helper.dart';
import 'package:news_app/features/news/cubit/headlines/headlines_cubit.dart';
import 'package:news_app/features/weather/cubit/weather_cubit.dart';
import 'package:news_app/features/news/cubit/bookmark/bookmark_cubit.dart';
import 'package:news_app/features/news/views/splash_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CacheHelper.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => HeadlinesCubit()),
            BlocProvider(create: (context) => WeatherCubit()),
            BlocProvider(create: (context) => BookmarkCubit()..fetchBookmarks()),
          ],
          child: MaterialApp(
            title: 'News App',
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              useMaterial3: true,
              colorScheme: ColorScheme.fromSeed(
                seedColor: const Color(0xFF1B4E8D),
                brightness: Brightness.light,
              ),
              textTheme: GoogleFonts.poppinsTextTheme(),
            ),
            home: const SplashScreen(),
          ),
        );
      },
    );
  }
}
