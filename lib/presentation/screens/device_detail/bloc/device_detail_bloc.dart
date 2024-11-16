import 'dart:async';
import 'dart:math';

import 'package:flex_sense/application/base_bloc/base_cubit.dart';
import 'package:flex_sense/data/di/service_locator.dart';
import 'package:flex_sense/data/repository/accel_repo/accel_repo.dart';
import 'package:flex_sense/data/repository/gyros_repo/gyros_repo.dart';
import 'package:flex_sense/data/repository/magnetic_repo/magnetic_repo.dart';
import 'package:flex_sense/data/repository/roll_pitch_yaw_repo/roll_pitch_yaw_repo.dart';
import 'package:flex_sense/plugin/device_core/device_core_plugin.dart';
import 'package:flex_sense/plugin/device_core/device_event_task.dart';
import 'package:flex_sense/plugin/device_core/enum/event_enum.dart';
import 'package:flex_sense/plugin/device_core/models/connected_device.dart';
import 'package:flex_sense/presentation/screens/device_detail/bloc/device_detail_state.dart';

class DeviceDetailBloc extends BaseCubit<DeviceDetailState> {
  DeviceDetailBloc()
      : super(DeviceDetailState(
          accelList: [],
          gyrosList: [],
          rollPitchYawList: [],
          magneticList: [],
        ));

  final _maxDataSize = 50;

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

  void setTimeStamp(DateTime timeStamp) {
    DeviceCorePlugin.setTimeStamp(address: state.device!.address, timeStamp: timeStamp);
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
      if (task.data['address'] != state.device!.address) {
        return;
      }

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
          _updateAccel(task);
          break;
        case EventEnum.onGyroNotified:
          _updateGyros(task);
          break;
        case EventEnum.onRollPitchYawNotified:
          _updateRollPitchYaw(task);
          break;
        case EventEnum.onMagNotified:
          _updateMagnetic(task);
          break;
        case EventEnum.onPressureNotified:
          break;
        default:
          break;
      }
    });
  }

  void _updateDeviceInfo(DeviceEventTask task) {
    emit(state.copyWith(deviceInfo: task.toDeviceInfo()));
  }

  void _updateTimeStamp(DeviceEventTask task) {
    emit(state.copyWith(timeStamp: task.toTimeStamp()));
  }

  void _updateErrorCode(DeviceEventTask task) {
    emit(state.copyWith(errorCode: task.toErrorCode()));
  }

  void _updateBatteryInfo(DeviceEventTask task) {
    emit(state.copyWith(batteryInfo: task.toBatteryInfo()));
  }

  void _updateAccel(DeviceEventTask task) {
    final newAccelList = task.toAccList();

    final accList = [...state.accelList, ...newAccelList];

    // Ensure the list does not exceed the maximum size
    if (accList.length > _maxDataSize) {
      // Remove elements from the beginning
      int itemsToRemove = accList.length - _maxDataSize;
      accList.removeRange(0, itemsToRemove);
    }

    emit(state.copyWith(accelList: accList));
  }

  void _updateGyros(DeviceEventTask task) {
    final newGyrosList = task.toGyrosList();
    final gyrosList = [...state.gyrosList, ...newGyrosList];

    // Ensure the list does not exceed the maximum size
    if (gyrosList.length > _maxDataSize) {
      // Remove elements from the beginning
      int itemsToRemove = gyrosList.length - _maxDataSize;
      gyrosList.removeRange(0, itemsToRemove);
    }

    emit(state.copyWith(gyrosList: gyrosList));
  }

  void _updateRollPitchYaw(DeviceEventTask task) {
    final newRollPitchYawList = task.toRollPitchYawList();
    final rollPitchYawList = [...state.rollPitchYawList, ...newRollPitchYawList];

    // Ensure the list does not exceed the maximum size
    if (rollPitchYawList.length > _maxDataSize) {
      // Remove elements from the beginning
      int itemsToRemove = rollPitchYawList.length - _maxDataSize;
      rollPitchYawList.removeRange(0, itemsToRemove);
    }

    emit(state.copyWith(rollPitchYawList: rollPitchYawList));
  }

  void _updateMagnetic(DeviceEventTask task) {
    final newMagneticList = task.toMagneticList();
    final magneticList = [...state.magneticList, ...newMagneticList];

    // Ensure the list does not exceed the maximum size
    if (magneticList.length > _maxDataSize) {
      // Remove elements from the beginning
      int itemsToRemove = magneticList.length - _maxDataSize;
      magneticList.removeRange(0, itemsToRemove);
    }

    emit(state.copyWith(magneticList: magneticList));
  }

  Future<List<dynamic>> onPressViewStoredAccelData() async {
    emit(state.copyWith(gettingLocalData: DeviceDetailGettingLocalData.accel));

    final acc = await serviceLocator.get<AccelRepo>().getLatest(limit: 100).get();

    emit(state.copyWith(gettingLocalData: DeviceDetailGettingLocalData.none));

    return acc;
  }

  Future<List<dynamic>> onPressViewStoredGyrosData() async {
    emit(state.copyWith(gettingLocalData: DeviceDetailGettingLocalData.gyros));

    final gyros = await serviceLocator.get<GyrosRepo>().getLatest(limit: 100).get();

    emit(state.copyWith(gettingLocalData: DeviceDetailGettingLocalData.none));

    return gyros;
  }

  Future<List<dynamic>> onPressViewStoredRollPitchYawData() async {
    emit(state.copyWith(gettingLocalData: DeviceDetailGettingLocalData.rollPitchYaw));

    final rollPitchYaw = await serviceLocator.get<RollPitchYawRepo>().getLatest(limit: 100).get();

    emit(state.copyWith(gettingLocalData: DeviceDetailGettingLocalData.none));

    return rollPitchYaw;
  }

  Future<List<dynamic>> onPressViewStoredMagneticData() async {
    emit(state.copyWith(gettingLocalData: DeviceDetailGettingLocalData.magnetic));

    final magnetic = await serviceLocator.get<MagneticRepo>().getLatest(limit: 100).get();

    emit(state.copyWith(gettingLocalData: DeviceDetailGettingLocalData.none));

    return magnetic;
  }
}
