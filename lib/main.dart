import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'router/app_router.dart';
import 'core/theme/app_theme.dart';

void main() {
  runApp(const RedeemersCrossApp());
}

class RedeemersCrossApp extends StatelessWidget {
  const RedeemersCrossApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: "Redeemer's Cross Ministries",
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: AppRouter.router,
    );
  }
}
