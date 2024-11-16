import 'dart:async';
import 'dart:ui';

import 'package:flex_sense/data/data_source/local/drift/app_database.dart';
import 'package:flex_sense/data/repository/accel_repo/accel_repo.dart';
import 'package:flex_sense/data/repository/accel_repo/accel_repo_impl.dart';
import 'package:flex_sense/data/repository/gyros_repo/gyros_repo.dart';
import 'package:flex_sense/data/repository/gyros_repo/gyros_repo_impl.dart';
import 'package:flex_sense/data/repository/magnetic_repo/magnetic_repo.dart';
import 'package:flex_sense/data/repository/magnetic_repo/magnetic_repo_impl.dart';
import 'package:flex_sense/data/repository/roll_pitch_yaw_repo/roll_pitch_yaw_repo.dart';
import 'package:flex_sense/data/repository/roll_pitch_yaw_repo/roll_pitch_yaw_repo_impl.dart';
import 'package:flex_sense/presentation/globals/global_states/global/global_bloc.dart';
import 'package:flex_sense/presentation/globals/global_states/system/system_bloc.dart';
import 'package:flex_sense/presentation/screens/connect_device/bloc/connect_device_screen_bloc.dart';
import 'package:flex_sense/presentation/screens/device_detail/bloc/device_detail_bloc.dart';
import 'package:flex_sense/presentation/screens/home/bloc/home_screen_bloc.dart';
import 'package:flex_sense/presentation/screens/splash/bloc/splash_screen_bloc.dart';
import 'package:get_it/get_it.dart';

// Global service locator instance.
final serviceLocator = GetIt.instance;

FutureOr<void> injectDependencies() async {
  _registerDataSources();
  _registerRepositories();
  _registerStates();
}

void _registerDataSources() {
  serviceLocator.registerLazySingleton<AppDatabase>(
    () => AppDatabase(),
  );
}

void _registerRepositories() {
  serviceLocator.registerLazySingleton<AccelRepo>(
    () => AccelRepoImpl(
      serviceLocator.get<AppDatabase>(),
    ),
  );

  serviceLocator.registerLazySingleton<GyrosRepo>(
    () => GyrosRepoImpl(
      serviceLocator.get<AppDatabase>(),
    ),
  );

  serviceLocator.registerLazySingleton<RollPitchYawRepo>(
    () => RollPitchYawRepoImpl(
      serviceLocator.get<AppDatabase>(),
    ),
  );

  serviceLocator.registerLazySingleton<MagneticRepo>(
    () => MagneticRepoImpl(
      serviceLocator.get<AppDatabase>(),
    ),
  );
}

void _registerStates() {
  // ******************* Global States *******************

  serviceLocator.registerSingleton<GlobalBloc>(
    GlobalBloc(),
  );

  serviceLocator.registerSingleton<SystemBloc>(
    SystemBloc(
      locale: const Locale('en'),
    ),
  );

  // ******************* Screen States *******************

  serviceLocator.registerFactory<SplashScreenBloc>(() {
    return SplashScreenBloc();
  });

  serviceLocator.registerFactory<HomeScreenBloc>(() {
    return HomeScreenBloc();
  });

  serviceLocator.registerFactory<ConnectDeviceScreenBloc>(() {
    return ConnectDeviceScreenBloc();
  });

  serviceLocator.registerFactory<DeviceDetailBloc>(() {
    return DeviceDetailBloc();
  });
}
