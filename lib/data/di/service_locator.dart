import 'dart:async';
import 'dart:ui';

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
  _registerStates();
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
