import 'dart:async';

import 'package:flex_sense/application/base_bloc/base_cubit.dart';
import 'package:flex_sense/data/di/service_locator.dart';
import 'package:flex_sense/data/repository/accel_repo/accel_repo.dart';
import 'package:flex_sense/data/repository/gyros_repo/gyros_repo.dart';
import 'package:flex_sense/data/repository/magnetic_repo/magnetic_repo.dart';
import 'package:flex_sense/data/repository/roll_pitch_yaw_repo/roll_pitch_yaw_repo.dart';
import 'package:flex_sense/plugin/device_core/device_core_plugin.dart';
import 'package:flex_sense/plugin/device_core/device_event_task.dart';
import 'package:flex_sense/plugin/device_core/enum/event_enum.dart';
import 'package:flex_sense/presentation/globals/global_states/global/global_state.dart';
import 'package:flex_sense/presentation/globals/global_states/global/reload_param.dart';

class GlobalBloc extends BaseCubit<GlobalState> {
  GlobalBloc() : super(GlobalState());
  final _reloadStream = StreamController<ReloadParam>.broadcast();
  StreamSubscription<DeviceEventTask?>? _deviceEventListener;

  @override
  Future<void> close() {
    _reloadStream.close();
    _deviceEventListener?.cancel();
    return super.close();
  }

  //************************ GLOBAL CHANGES ****************************** */
  Stream<ReloadParam> listenGlobalChanges() {
    return _reloadStream.stream;
  }

  void notifyGlobalChanges(ReloadParam param) {
    return _reloadStream.add(param);
  }

  void subscribeDeviceEventListener() async {
    _deviceEventListener?.cancel();
    _deviceEventListener = DeviceCorePlugin.listenEvent().listen((task) {
      switch (task.event) {
        case EventEnum.onAccNotified:
          _saveAccel(task);
          break;
        case EventEnum.onGyroNotified:
          _saveGyros(task);
          break;
        case EventEnum.onRollPitchYawNotified:
          _saveRollPitchYaw(task);
          break;
        case EventEnum.onMagNotified:
          _saveMagnetic(task);
          break;
        case EventEnum.onPressureNotified:
          break;
        default:
          break;
      }
    });
  }

  void _saveAccel(DeviceEventTask task) {
    final newAccelList = task.toAccList();
    final newAccelEntities = newAccelList.map((e) => e.toAccelEntityData()).toList();

    serviceLocator.get<AccelRepo>().insertAccelDataList(newAccelEntities);
  }

  void _saveGyros(DeviceEventTask task) {
    final newGyrosList = task.toGyrosList();
    final newGyrosEntities = newGyrosList.map((e) => e.toGyrosEntityData()).toList();

    serviceLocator.get<GyrosRepo>().insertGyrosDataList(newGyrosEntities);
  }

  void _saveRollPitchYaw(DeviceEventTask task) {
    final newRollPitchYawList = task.toRollPitchYawList();
    final newRollPitchYawEntities = newRollPitchYawList.map((e) => e.toRollPitchYawEntityData()).toList();

    serviceLocator.get<RollPitchYawRepo>().insertRollPitchYawDataList(newRollPitchYawEntities);
  }

  void _saveMagnetic(DeviceEventTask task) {
    final newMagneticList = task.toMagneticList();

    final newMagneticEntities = newMagneticList.map((e) => e.toMagneticEntityData()).toList();
    serviceLocator.get<MagneticRepo>().insertMagneticDataList(newMagneticEntities);
  }
}
