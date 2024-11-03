import 'dart:async';

import 'package:flex_sense/app_core/base_bloc/base_cubit.dart';
import 'package:flex_sense/plugin/device_core/device_core_plugin.dart';
import 'package:flex_sense/plugin/device_core/device_event_task.dart';
import 'package:flex_sense/plugin/device_core/enum/event_enum.dart';
import 'package:flex_sense/plugin/device_core/models/connected_device.dart';
import 'package:flex_sense/presentation/screens/device_detail/bloc/device_detail_state.dart';

class DeviceDetailBloc extends BaseCubit<DeviceDetailState> {
  DeviceDetailBloc() : super(DeviceDetailState());

  StreamSubscription<DeviceEventTask?>? _deviceEventListener;

  void initState(ConnectedDevice device) {
    emit(state.copyWith(device: device));
    _setupDeviceEventListener();
  }

  @override
  Future<void> close() {
    _deviceEventListener?.cancel();
    return super.close();
  }

  void getDeviceInfo() {
    DeviceCorePlugin.getDeviceInfo(address: state.device!.address);
  }

  void getTimeStamp() {
    DeviceCorePlugin.getTimeStamp(address: state.device!.address);
  }

  void setTimeStamp() {
    DeviceCorePlugin.setTimeStamp(address: state.device!.address);
  }

  void getErrorCode() {
    DeviceCorePlugin.getErrorCode(address: state.device!.address);
  }

  void getBatteryInfo() {
    DeviceCorePlugin.getBatteryInfo(address: state.device!.address);
  }

  void _setupDeviceEventListener() async {
    _deviceEventListener?.cancel();
    _deviceEventListener = DeviceCorePlugin.listenEvent().listen((task) {
      if(task.data['address'] != state.device!.address) {
        return;
      }

      print("_deviceEventListener: $task");

      switch (task.event) {
        case EventEnum.onDeviceInfoRsp:
          _updateDeviceInfo(task);
          break;
        case EventEnum.onTimeStampRsp:
          _updateTimeStamp(task);
          break;
        case EventEnum.onErrorCodeRsp:
          _updateErrorCode(task);
          break;
        case EventEnum.onBatteryInfoRsp:
          // _updateBatteryInfo(task);
          break;
        case EventEnum.onAccNotified:
          break;
        case EventEnum.onGyroNotified:
          break;
        case EventEnum.onRollPitchYawNotified:
          break;
        case EventEnum.onMagNotified:
          break;
        case EventEnum.onPressureNotified:
          break;
        default:
          break;
      }
    });
  }

  void _updateDeviceInfo(DeviceEventTask task) {
    print('_updateDeviceInfo:');
    emit(state.copyWith(deviceInfo: task.toDeviceInfo()));
  }

  void _updateTimeStamp(DeviceEventTask task) {
    final timeStamp = task.data as int;
    print('timeStamp: $timeStamp');
  }

  void _updateErrorCode(DeviceEventTask task) {
    emit(state.copyWith(errorCode: task.toErrorCode()));
  }

  void _updateBatteryInfo(DeviceEventTask task) {
    emit(state.copyWith(batteryInfo: task.toBatteryInfo()));
  }
}
