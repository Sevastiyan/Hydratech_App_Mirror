import 'package:flex_sense/presentation/base_bloc/base_cubit.dart';
import 'package:flex_sense/application/resource/value_manager.dart';
import 'package:flex_sense/application/util/logger.dart';
import 'package:flex_sense/presentation/globals/global_states/system/system_bloc.dart';
import 'package:flex_sense/presentation/l10n/locale_enum.dart';
import 'package:flex_sense/presentation/navigation/app_state/app_state_helper.dart';
import 'package:flex_sense/presentation/screens/splash/bloc/splash_screen_state.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class SplashScreenBloc extends BaseCubit<SplashScreenState> {
  SplashScreenBloc() : super(SplashScreenState());

  void setUpAppConfiguration(BuildContext context) {
    try {
      _setupLocale(context);

      Future.delayed(DurationsApp.sec1, () => AppStateHelper.handleInitialization());
    } catch (error) {
      Log.e('splash_screen_bloc setUpAppConfiguration $error');
    }
  }

  void _setupLocale(BuildContext context) {
    Intl.defaultLocale = LocaleEnum.vi.getValueForDateTimeFormat;
    context.read<SystemBloc>().changeLocaleData(LocaleEnum.en);
  }
}
