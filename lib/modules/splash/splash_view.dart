import 'dart:async';
import 'package:flutter/material.dart';
import 'package:news_app/core/routes/page_routes_name.dart';
import 'package:news_app/main.dart';

class SplashView extends StatefulWidget {
  static const String routeName = "/";
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    Timer(
      const Duration(seconds: 2),
          () {
        navigatorKey.currentState?.pushReplacementNamed(
          PageRoutesName.homeView,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset("assets/news_logo.png"),
      ),
    );
  }
}
