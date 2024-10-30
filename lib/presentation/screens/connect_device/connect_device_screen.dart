import 'package:app_settings/app_settings.dart';
import 'package:flex_sense/data/di/service_locator.dart';
import 'package:flex_sense/plugin/device_core/models/found_device.dart';
import 'package:flex_sense/presentation/navigation/app_navigation.dart';
import 'package:flex_sense/presentation/navigation/app_routes.dart';
import 'package:flex_sense/presentation/screens/connect_device/connecing_device_dialog.dart';
import 'package:flex_sense/presentation/screens/connect_device/connect_device_screen_bloc.dart';
import 'package:flex_sense/presentation/screens/connect_device/connect_device_screen_state.dart';
import 'package:flex_sense/presentation/widgets/commons/app_bar/custom_app_bar.dart';
import 'package:flex_sense/presentation/widgets/commons/button/filled_button.dart';
import 'package:flex_sense/presentation/screens/connect_device/found_device_card.dart';
import 'package:flex_sense/presentation/widgets/commons/dialog/custom_dialog.dart';
import 'package:flex_sense/resources/colors/app_colors.dart';
import 'package:flex_sense/resources/fonts/app_font.dart';
import 'package:flex_sense/resources/images/app_images.dart';
import 'package:flex_sense/resources/strings/app_strings.dart';
import 'package:flex_sense/resources/styles/app_text_style.dart';
import 'package:flex_sense/resources/value_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';

class ConnectingDeviceScreen extends StatefulWidget {
  const ConnectingDeviceScreen({super.key});

  @override
  State<ConnectingDeviceScreen> createState() => _ConnectingDeviceScreenState();
}

class _ConnectingDeviceScreenState extends State<ConnectingDeviceScreen>
    with WidgetsBindingObserver {
  final _bloc = serviceLocator.get<ConnectDeviceScreenBloc>();

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.initState();
    });
    WidgetsBinding.instance.addObserver(this);
    super.initState();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _bloc.close();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    switch (state) {
      case AppLifecycleState.resumed:
        _bloc.restartBluetoothListener();
        _handleResumedState();
        break;
      case AppLifecycleState.paused:
        _bloc.pauseBluetoothListener();
        break;
      default:
        break;
    }
  }

  void _handleResumedState() async {
    switch (_bloc.state.screenState) {
      case ScreenState.checkPermission:
      case ScreenState.checkBluetooth:
        AppNavigation.popUntil(context, AppRoutes.connectingDevice);
        _bloc.handleScreenState(ScreenState.checkPermission);
        break;
      default:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: BlocProvider.value(
        value: _bloc,
        child: Scaffold(
          appBar: _buildAppBar(),
          body: BlocConsumer<ConnectDeviceScreenBloc, ConnectDeviceScreenState>(
            listenWhen: (previous, current) =>
                previous.screenState != current.screenState ||
                previous.dialogState != current.dialogState,
            listener: (ctx, state) {
              _handleListener(state);
            },
            buildWhen: (previous, current) => previous.screenState != current.screenState,
            builder: (ctx, state) {
              switch (state.screenState) {
                case ScreenState.none:
                case ScreenState.checkPermission:
                case ScreenState.checkBluetooth:
                case ScreenState.checkLocation:
                case ScreenState.error:
                case ScreenState.scanning:
                case ScreenState.deviceConnecting:
                // TODO
                // return _renderScanningScreen();
                case ScreenState.deviceConnected:
                  // TODO
                  // return _renderDeviceFound(state.connectingDevice);
                  return _buildBody();
              }
            },
          ),
        ),
      ),
    );
  }

  CustomAppBar _buildAppBar() {
    return CustomAppBar(
      leadingWidget: IconButton(
        icon: const Icon(Icons.close),
        onPressed: () => AppNavigation.back(context),
      ),
    );
  }

  void _handleListener(ConnectDeviceScreenState state) {
    if (!mounted) {
      return;
    }

    AppNavigation.popUntil(context, AppRoutes.connectingDevice);

    switch (state.dialogState) {
      case DialogState.none:
        break;
      case DialogState.requireBluetoothPermission:
      case DialogState.bluetoothNotAvailable:
        _showBluetoothPermissionDialog();
      case DialogState.requireLocationPermission:
      case DialogState.locationNotAvailable:
        _showLocationPermissionDialog();
      case DialogState.pairingDevice:
        _showConnectingDevice(state.connectingDevice);
      case DialogState.pairingFailed:
        _showConnectFailed();
    }
  }

  Widget _buildBody() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            AppStrings.connectingToYourDevicePleaseWait,
            style:
                AppTextStyles.semiBold(color: AppColors.blackSecondary, fontSize: AppFontSize.s20),
            textAlign: TextAlign.center,
          ),
          Lottie.asset(
            height: 200,
            width: 200,
            AppImages.bluetoothScanning,
            frameRate: FrameRate.max,
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Text(
              AppStrings.makeSureDeviceIsTurnedOn,
              style: AppTextStyles.regular(color: AppColors.blackSecondary),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: 2,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.only(bottom: 12),
                  child: FoundDeviceCard(
                    deviceName: 'Device 1',
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  /*
*** DIALOG
*/

  void _showConnectingDevice(FoundDevice? device) {
    if (device == null) return;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        return ConnectingDeviceDialog(deviceName: device.name ?? device.address);
      },
    );
  }

  void _showConnectFailed() {
    AppNavigation.popUntil(context, AppRoutes.connectingDevice);
    showDialog(
      context: context,
      builder: (dialogContext) {
        return CustomDialog(
          imagePath: AppImages.icError,
          imageHeight: SizeApp.s52,
          title: AppStrings.failedToConnect,
          message: AppStrings.makeSureDeviceIsTurnedOn,
          positiveButtonText: AppStrings.ok,
          onPressPositiveButton: () {
            AppNavigation.pop(context);
          },
        );
      },
    );
  }

  void _showBluetoothPermissionDialog() {
    showDialog(
        barrierDismissible: false,
        context: context,
        builder: (ctx) {
          return CustomDialog(
            isErrorDialog: false,
            isTitleCenter: true,
            title: AppStrings.flexoWouldLikeToAccessBluetooth,
            message: AppStrings.toConnectToDeviceWeNeed,
            positiveButtonText: AppStrings.goToSettings,
            onPressPositiveButton: () {
              AppNavigation.pop(context);
              AppSettings.openAppSettings();
            },
            negativeButtonText: AppStrings.cancel,
            onPressNegativeButton: () async {
              AppNavigation.popUntil(context, AppRoutes.home);
            },
          );
        });
  }

  void _showLocationPermissionDialog() {
    showDialog(
        barrierDismissible: false,
        context: context,
        builder: (ctx) {
          return CustomDialog(
            isErrorDialog: false,
            isTitleCenter: true,
            title: AppStrings.flexoWouldLikeToAccessLocation,
            message: AppStrings.toConnectToDeviceWeNeedLocation,
            positiveButtonText: AppStrings.goToSettings,
            onPressPositiveButton: () {
              AppNavigation.pop(context);
              AppSettings.openAppSettings();
            },
            negativeButtonText: AppStrings.cancel,
            onPressNegativeButton: () async {
              AppNavigation.pop(context);
            },
          );
        });
  }
}
