import 'package:flex_sense/presentation/navigation/app_navigation.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

//Run this command to generate new locale strings
//flutter gen-l10n
class AppStrings {
  static AppLocalizations getLocalization() {
    // fixme, to many null check operators
    return AppLocalizations.of(AppNavigation.navigatorKey.currentContext!)!;
  }

  static String replaceValue = '@value';
  static String get home => getLocalization().home;
  static String get noDevice => getLocalization().noDevice;
  static String get connectYourDeviceToStart => getLocalization().connectYourDeviceToStart;
  static String get addDevice => getLocalization().addDevice;
  static String get flexoWouldLikeToAccessBluetooth =>
      getLocalization().flexoWouldLikeToAccessBluetooth;
  static String get toConnectToDeviceWeNeed => getLocalization().toConnectToDeviceWeNeed;
  static String get goToSettings => getLocalization().goToSettings;
  static String get cancel => getLocalization().cancel;
  static String get scanningYourDevice => getLocalization().scanningYourDevice;
  static String get connect => getLocalization().connect;
  static String get connectingToYourDevicePleaseWait =>
      getLocalization().connectingToYourDevicePleaseWait;
  static String get failedToConnect => getLocalization().failedToConnect;
  static String get makeSureDeviceIsTurnedOn => getLocalization().makeSureDeviceIsTurnedOn;
  static String get ok => getLocalization().ok;
  static String get successfullyConnected => getLocalization().successfullyConnected;
  static String get yourDeviceHasBeenConnected => getLocalization().yourDeviceHasBeenConnected;
  static String get pair => getLocalization().pair;
}
