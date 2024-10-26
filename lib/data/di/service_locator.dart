import 'dart:async';
import 'dart:ui';

import 'package:flex_sense/presentation/globals/global_states/system/system_bloc.dart';
import 'package:get_it/get_it.dart';

// Global service locator instance.
final serviceLocator = GetIt.instance;

FutureOr<void> injectDependencies() async {
  _registerStates();
}

void _registerStates() {
  // ******************* Global States *******************
  serviceLocator.registerSingleton<SystemBloc>(
    SystemBloc(
      locale: const Locale('en'),
    ),
  );
}
