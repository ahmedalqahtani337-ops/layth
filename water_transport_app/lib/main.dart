import 'package:flutter/material.dart';
import 'package:water_transport_app/core/app_router.dart';
import 'package:water_transport_app/core/theme/app_theme.dart';
import 'package:water_transport_app/core/services/locator_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupLocator();
  runApp(const WaterTransportApp());
}

class WaterTransportApp extends StatelessWidget {
  const WaterTransportApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ليث أويل ـ نقل المياه',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      onGenerateRoute: AppRouter.onGenerateRoute,
      initialRoute: AppRoutes.splash,
    );
  }
}
