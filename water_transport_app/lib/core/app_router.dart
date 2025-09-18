import 'package:flutter/material.dart';
import 'package:water_transport_app/features/auth/presentation/pages/login_page.dart';
import 'package:water_transport_app/features/auth/presentation/pages/splash_page.dart';
import 'package:water_transport_app/features/admin/presentation/pages/admin_dashboard_page.dart';
import 'package:water_transport_app/features/admin/presentation/pages/manage_governorates_page.dart';
import 'package:water_transport_app/features/admin/presentation/pages/manage_directorates_page.dart';
import 'package:water_transport_app/features/admin/presentation/pages/manage_hospitals_page.dart';
import 'package:water_transport_app/features/admin/presentation/pages/manage_drivers_page.dart';
import 'package:water_transport_app/features/driver/presentation/pages/driver_dashboard_page.dart';
import 'package:water_transport_app/features/driver/presentation/pages/upload_delivery_page.dart';
import 'package:water_transport_app/features/driver/presentation/pages/driver_deliveries_page.dart';

class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String adminDashboard = '/admin/dashboard';
  static const String manageGovernorates = '/admin/governorates';
  static const String manageDirectorates = '/admin/directorates';
  static const String manageHospitals = '/admin/hospitals';
  static const String manageDrivers = '/admin/drivers';
  static const String driverDashboard = '/driver/dashboard';
  static const String uploadDelivery = '/driver/upload';
  static const String driverDeliveries = '/driver/deliveries';
}

class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return MaterialPageRoute(builder: (_) => const SplashPage());
      case AppRoutes.login:
        return MaterialPageRoute(builder: (_) => const LoginPage());
      case AppRoutes.adminDashboard:
        return MaterialPageRoute(builder: (_) => const AdminDashboardPage());
      case AppRoutes.manageGovernorates:
        return MaterialPageRoute(builder: (_) => const ManageGovernoratesPage());
      case AppRoutes.manageDirectorates:
        final args = settings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute(
          builder: (_) => ManageDirectoratesPage(
            governorateId: args?['governorateId'],
            governorateName: args?['governorateName'],
          ),
        );
      case AppRoutes.manageHospitals:
        final args = settings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute(
          builder: (_) => ManageHospitalsPage(
            directorateId: args?['directorateId'],
            directorateName: args?['directorateName'],
          ),
        );
      case AppRoutes.manageDrivers:
        return MaterialPageRoute(builder: (_) => const ManageDriversPage());
      case AppRoutes.driverDashboard:
        return MaterialPageRoute(builder: (_) => const DriverDashboardPage());
      case AppRoutes.uploadDelivery:
        return MaterialPageRoute(builder: (_) => const UploadDeliveryPage());
      case AppRoutes.driverDeliveries:
        return MaterialPageRoute(builder: (_) => const DriverDeliveriesPage());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('لا توجد صفحة بهذا المسار: ${settings.name}'),
            ),
          ),
        );
    }
  }
}
