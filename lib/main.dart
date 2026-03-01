import 'package:flutter/material.dart';
import 'package:news_app/core/routes/app_router.dart';
import 'package:news_app/core/theme/app_theme_manager.dart';
import 'package:news_app/modules/home/view_model/home_view.dart';
import 'package:news_app/modules/home/view_model/theme_view_model.dart';
import 'package:provider/provider.dart';

GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => HomeViewModel()),
        ChangeNotifierProvider(create: (context) => ThemeViewModel()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<ThemeViewModel>(context);
    return MaterialApp(
      navigatorKey: navigatorKey,
      themeMode: themeProvider.themeMode,
      theme: AppThemeManager.lightTheme,
      darkTheme: AppThemeManager.darkTheme,
      debugShowCheckedModeBanner: false,
      onGenerateRoute: AppRouter.onGenerateRoute,
    );
  }
}
