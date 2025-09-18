import 'package:get_it/get_it.dart';
import 'package:water_transport_app/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:water_transport_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:water_transport_app/features/auth/domain/usecases/login_usecase.dart';
import 'package:water_transport_app/features/auth/domain/usecases/logout_usecase.dart';
import 'package:water_transport_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:water_transport_app/features/admin/data/repositories/admin_repository_impl.dart';
import 'package:water_transport_app/features/admin/domain/repositories/admin_repository.dart';
import 'package:water_transport_app/features/admin/domain/usecases/manage_governorates_usecase.dart';
import 'package:water_transport_app/features/admin/domain/usecases/manage_directorates_usecase.dart';
import 'package:water_transport_app/features/admin/domain/usecases/manage_hospitals_usecase.dart';
import 'package:water_transport_app/features/admin/domain/usecases/manage_drivers_usecase.dart';
import 'package:water_transport_app/features/admin/presentation/bloc/admin_bloc.dart';
import 'package:water_transport_app/features/driver/data/repositories/driver_repository_impl.dart';
import 'package:water_transport_app/features/driver/domain/repositories/driver_repository.dart';
import 'package:water_transport_app/features/driver/domain/usecases/upload_delivery_usecase.dart';
import 'package:water_transport_app/features/driver/domain/usecases/get_driver_deliveries_usecase.dart';
import 'package:water_transport_app/features/driver/presentation/bloc/driver_bloc.dart';
import 'package:water_transport_app/core/services/firebase_service.dart';
import 'package:water_transport_app/core/services/storage_service.dart';
import 'package:water_transport_app/core/services/navigation_service.dart';

final getIt = GetIt.instance;

Future<void> setupLocator() async {
  // Services
  getIt.registerLazySingleton<FirebaseService>(() => FirebaseService());
  getIt.registerLazySingleton<StorageService>(() => StorageService());
  getIt.registerLazySingleton<NavigationService>(() => NavigationService());

  // Repositories
  getIt.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(getIt<FirebaseService>()));
  getIt.registerLazySingleton<AdminRepository>(() => AdminRepositoryImpl(getIt<FirebaseService>()));
  getIt.registerLazySingleton<DriverRepository>(() => DriverRepositoryImpl(getIt<FirebaseService>()));

  // Use Cases - Auth
  getIt.registerLazySingleton(() => LoginUseCase(getIt<AuthRepository>()));
  getIt.registerLazySingleton(() => LogoutUseCase(getIt<AuthRepository>()));

  // Use Cases - Admin
  getIt.registerLazySingleton(() => ManageGovernoratesUseCase(getIt<AdminRepository>()));
  getIt.registerLazySingleton(() => ManageDirectoratesUseCase(getIt<AdminRepository>()));
  getIt.registerLazySingleton(() => ManageHospitalsUseCase(getIt<AdminRepository>()));
  getIt.registerLazySingleton(() => ManageDriversUseCase(getIt<AdminRepository>()));

  // Use Cases - Driver
  getIt.registerLazySingleton(() => UploadDeliveryUseCase(getIt<DriverRepository>()));
  getIt.registerLazySingleton(() => GetDriverDeliveriesUseCase(getIt<DriverRepository>()));

  // BLoCs
  getIt.registerFactory(() => AuthBloc(
        loginUseCase: getIt<LoginUseCase>(),
        logoutUseCase: getIt<LogoutUseCase>(),
      ));
  getIt.registerFactory(() => AdminBloc(
        manageGovernoratesUseCase: getIt<ManageGovernoratesUseCase>(),
        manageDirectoratesUseCase: getIt<ManageDirectoratesUseCase>(),
        manageHospitalsUseCase: getIt<ManageHospitalsUseCase>(),
        manageDriversUseCase: getIt<ManageDriversUseCase>(),
      ));
  getIt.registerFactory(() => DriverBloc(
        uploadDeliveryUseCase: getIt<UploadDeliveryUseCase>(),
        getDriverDeliveriesUseCase: getIt<GetDriverDeliveriesUseCase>(),
      ));
}
