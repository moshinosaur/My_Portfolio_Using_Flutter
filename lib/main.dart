import 'package:flutter/material.dart';
import 'package:my_portfolio/wigets/browser_zoom.dart';

import 'app_colors.dart';
import 'screen/home_screen.dart';
// import 'widgets/browser_zoom.dart';

void main() => runApp(const PortfolioApp());

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kheng Khemrak',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
          surface: Colors.white,
          onSurface: AppColors.dark,
        ),
        scaffoldBackgroundColor: Colors.white,
      ),
      builder: (context, child) => BrowserZoom(child: child!),
      home: const HomeScreen(),
    );
  }
}