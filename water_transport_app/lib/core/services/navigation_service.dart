import 'package:flutter/material.dart';
import 'package:water_transport_app/core/app_router.dart';

class NavigationService {
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  Future<dynamic> navigateTo(String routeName, {Object? arguments}) {
    return navigatorKey.currentState!.pushNamed(routeName, arguments: arguments);
  }

  Future<dynamic> navigateToAndReplace(String routeName, {Object? arguments}) {
    return navigatorKey.currentState!.pushReplacementNamed(routeName, arguments: arguments);
  }

  Future<dynamic> navigateToAndRemoveUntil(String routeName, {Object? arguments}) {
    return navigatorKey.currentState!.pushNamedAndRemoveUntil(
      routeName,
      (route) => false,
      arguments: arguments,
    );
  }

  void goBack() {
    return navigatorKey.currentState!.pop();
  }

  // Convenience methods for common navigation
  void goToLogin() {
    navigateToAndRemoveUntil(AppRoutes.login);
  }

  void goToAdminDashboard() {
    navigateToAndRemoveUntil(AppRoutes.adminDashboard);
  }

  void goToDriverDashboard() {
    navigateToAndRemoveUntil(AppRoutes.driverDashboard);
  }

  void goToManageGovernorates() {
    navigateTo(AppRoutes.manageGovernorates);
  }

  void goToManageDirectorates({required String governorateId, required String governorateName}) {
    navigateTo(
      AppRoutes.manageDirectorates,
      arguments: {
        'governorateId': governorateId,
        'governorateName': governorateName,
      },
    );
  }

  void goToManageHospitals({required String directorateId, required String directorateName}) {
    navigateTo(
      AppRoutes.manageHospitals,
      arguments: {
        'directorateId': directorateId,
        'directorateName': directorateName,
      },
    );
  }

  void goToManageDrivers() {
    navigateTo(AppRoutes.manageDrivers);
  }

  void goToUploadDelivery() {
    navigateTo(AppRoutes.uploadDelivery);
  }

  void goToDriverDeliveries() {
    navigateTo(AppRoutes.driverDeliveries);
  }
}
