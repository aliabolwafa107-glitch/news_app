import 'package:flutter/material.dart';
import 'package:news_app/core/routes/page_routes_name.dart';
import 'package:news_app/modules/home/category_home_view.dart';
import 'package:news_app/modules/splash/splash_view.dart';

class AppRouter {
  static Route onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case PageRoutesName.initial:
        return MaterialPageRoute(
          builder: (context) => const SplashView(),
          settings: settings,
        );
      case PageRoutesName.homeView:
        return MaterialPageRoute(
          builder: (context) => const CategoryHomeView(),
          settings: settings,
        );
      default:
        return MaterialPageRoute(
          builder: (context) => const SplashView(),
          settings: settings,
        );
    }
  }
}
