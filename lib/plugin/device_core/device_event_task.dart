import 'package:flex_sense/plugin/device_core/enum/event_enum.dart';
import 'package:flex_sense/plugin/device_core/models/connected_device.dart';
import 'package:flex_sense/plugin/device_core/models/found_device.dart';

class DeviceEventTask {
  final EventEnum? event;
  final dynamic data;

  DeviceEventTask({
    this.event,
    required this.data,
  });

  @override
  String toString() => 'DeviceEventTask(event: $event, data: $data)';

  FoundDevice toScannedDevice() {
    return FoundDevice.fromMap(data);
  }

  ConnectedDevice toConnectedDevice() {
    return ConnectedDevice.fromMap(data);
  }
}
