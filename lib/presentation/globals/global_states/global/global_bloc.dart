import 'dart:async';

import 'package:flex_sense/data/data_source/network/schedulers/update_data_handler.dart';
import 'package:flex_sense/data/repository/pressure_repo/pressure_repo.dart';
import 'package:flex_sense/presentation/base_bloc/base_cubit.dart';
import 'package:flex_sense/data/di/service_locator.dart';
import 'package:flex_sense/data/repository/imu_repo/imu_repo.dart';
import 'package:flex_sense/data/repository/magnetic_repo/magnetic_repo.dart';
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
        case EventEnum.onImuNotified:
          _saveImu(task);
          break;
        case EventEnum.onMagNotified:
          _saveMagnetic(task);
          break;
        case EventEnum.onPressureNotified:
          _savePressure(task);
          break;
        default:
          break;
      }
    });
    
    serviceLocator.get<UpdateDataHandler>().startSyncingData();
  }

  void _saveImu(DeviceEventTask task) {
    final newImuList = task.toImuList();
    final newImuEntities = newImuList.map((e) => e.toImuEntityData()).toList();

    serviceLocator.get<ImuRepo>().insertImuDataList(newImuEntities);
  }

  void _saveMagnetic(DeviceEventTask task) {
    final newMagneticList = task.toMagneticList();

    final newMagneticEntities = newMagneticList.map((e) => e.toMagneticEntityData()).toList();
    serviceLocator.get<MagneticRepo>().insertMagneticDataList(newMagneticEntities);
  }

  void _savePressure(DeviceEventTask task) {
    final newPressureList = task.toPressureList();
    final newPressureEntities = newPressureList.map((e) => e.toPressureEntityData()).toList();
    serviceLocator.get<PressureRepo>().insertPressureDataList(newPressureEntities);
  }
}
