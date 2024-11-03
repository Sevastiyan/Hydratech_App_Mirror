import 'package:flex_sense/data/di/service_locator.dart';
import 'package:flex_sense/plugin/device_core/models/connected_device.dart';
import 'package:flex_sense/presentation/navigation/app_navigation.dart';
import 'package:flex_sense/presentation/navigation/app_routes.dart';
import 'package:flex_sense/presentation/screens/device_detail/bloc/device_detail_bloc.dart';
import 'package:flex_sense/presentation/screens/device_detail/bloc/device_detail_bloc_listener.dart';
import 'package:flex_sense/presentation/screens/device_detail/bloc/device_detail_state.dart';
import 'package:flex_sense/presentation/widgets/commons/app_bar/custom_app_bar.dart';
import 'package:flex_sense/presentation/widgets/commons/button/filled_button.dart';
import 'package:flex_sense/presentation/widgets/commons/dialog/custom_dialog.dart';
import 'package:flex_sense/resources/colors/app_colors.dart';
import 'package:flex_sense/resources/fonts/app_font.dart';
import 'package:flex_sense/resources/images/app_images.dart';
import 'package:flex_sense/resources/strings/app_strings.dart';
import 'package:flex_sense/resources/styles/app_text_style.dart';
import 'package:flex_sense/resources/value_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DeviceDetailScreen extends StatefulWidget {
  const DeviceDetailScreen({super.key});

  @override
  State<DeviceDetailScreen> createState() => _DeviceDetailScreenState();
}

class _DeviceDetailScreenState extends State<DeviceDetailScreen> {
  final _bloc = serviceLocator.get<DeviceDetailBloc>();
  var inited = false;
  late ConnectedDevice _device;

  @override
  void didChangeDependencies() {
    if (!inited) {
      _device = ModalRoute.of(context)!.settings.arguments as ConnectedDevice;
      _bloc.initState(_device);
      inited = true;
    }

    super.didChangeDependencies();
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  void _onDeviceInfoUpdated(BuildContext context, DeviceDetailState state) {
    AppNavigation.popUntil(context, AppRoutes.deviceDetail);
    showDialog(
      context: context,
      builder: (dialogContext) {
        return CustomDialog(
          imageHeight: SizeApp.s52,
          title: AppStrings.deviceInfo,
          message: '${AppStrings.deviceName}: ${state.deviceInfo?.deviceName ?? '-'}\n ' +
              '${AppStrings.deviceAddress}: ${state.deviceInfo?.deviceAddress ?? '-'}\n ' +
              '${AppStrings.hwVersion}: ${state.deviceInfo?.hwVersion ?? '-'}\n ' +
              '${AppStrings.fwVersion}: ${state.deviceInfo?.fwVersion ?? '-'}\n ',
          positiveButtonText: AppStrings.ok,
          onPressPositiveButton: () {
            AppNavigation.pop(context);
          },
        );
      },
    );
  }

  void _onTimeStampUpdated(BuildContext context, DeviceDetailState state) {
    AppNavigation.popUntil(context, AppRoutes.deviceDetail);
    showDialog(
      context: context,
      builder: (dialogContext) {
        return CustomDialog(
          imageHeight: SizeApp.s52,
          title: AppStrings.timestamp,
          message:
              '${AppStrings.timestamp}: ${state.timeStamp?.time}\n ',
          positiveButtonText: AppStrings.ok,
          onPressPositiveButton: () {
            AppNavigation.pop(context);
          },
        );
      },
    );
  }

  void _onErrorCodeUpdated(BuildContext context, DeviceDetailState state) {
    AppNavigation.popUntil(context, AppRoutes.deviceDetail);
    showDialog(
      context: context,
      builder: (dialogContext) {
        return CustomDialog(
          imageHeight: SizeApp.s52,
          title: AppStrings.errorCode,
          message: '${AppStrings.imuSensor}: ${state.errorCode?.imuSensor ?? '-'}\n ' +
              '${AppStrings.magSensor}: ${state.errorCode?.magSensor ?? '-'}\n ' +
              '${AppStrings.batteryMonitor}: ${state.errorCode?.batteryMonitor ?? '-'}\n ',
          positiveButtonText: AppStrings.ok,
          onPressPositiveButton: () {
            AppNavigation.pop(context);
          },
        );
      },
    );
  }

  void _onBatteryInfoUpdated(BuildContext context, DeviceDetailState state) {
    AppNavigation.popUntil(context, AppRoutes.deviceDetail);
    showDialog(
      context: context,
      builder: (dialogContext) {
        return CustomDialog(
          imageHeight: SizeApp.s52,
          title: AppStrings.batteryInfo,
          message: '${AppStrings.isCharging}: ${state.batteryInfo?.isCharging ?? '-'}\n ' +
              '${AppStrings.batteryLevel}: ${state.batteryInfo?.level ?? '-'}\n ' +
              '${AppStrings.voltage}: ${state.batteryInfo?.voltage ?? '-'}\n ',
          positiveButtonText: AppStrings.ok,
          onPressPositiveButton: () {
            AppNavigation.pop(context);
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _bloc,
      child: MultiBlocListener(
        listeners: [
          DeviceDetailDeviceInfoListener(listener: _onDeviceInfoUpdated),
          DeviceDetailTimestampListener(listener: _onTimeStampUpdated),
          DeviceDetailErrorCodeListener(listener: _onErrorCodeUpdated),
          DeviceDetailBatteryInfoListener(listener: _onBatteryInfoUpdated),
        ],
        child: Scaffold(
          appBar: _buildAppBar(),
          body: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                FilledButtonApp(
                  label: AppStrings.getDeviceInfo,
                  onPressed: () => _bloc.getDeviceInfo(),
                ),
                const SizedBox(height: 16),
                FilledButtonApp(
                  label: AppStrings.getTimeStamp,
                  onPressed: () => _bloc.getTimeStamp(),
                ),
                const SizedBox(height: 16),
                FilledButtonApp(
                  label: AppStrings.setTimeStamp,
                  onPressed: () => _bloc.setTimeStamp(DateTime.now()),
                ),
                const SizedBox(height: 16),
                FilledButtonApp(
                  label: AppStrings.getErrorCode,
                  onPressed: () => _bloc.getErrorCode(),
                ),
                const SizedBox(height: 16),
                FilledButtonApp(
                  label: AppStrings.getBatteryInfo,
                  onPressed: () => _bloc.getBatteryInfo(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  CustomAppBar _buildAppBar() {
    return CustomAppBar(
      leadingWidget: IconButton(
        icon: Icon(Icons.close, color: AppColors.black1),
        onPressed: () => AppNavigation.pop(context),
      ),
      titleWidget: Text(
        AppStrings.deviceDetail,
        style: AppTextStyles.semiBold(color: AppColors.blackSecondary, fontSize: AppFontSize.s20),
        textAlign: TextAlign.center,
      ),
    );
  }
}
