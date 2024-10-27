import 'package:flex_sense/plugin/device_core/constant/device_core_event.dart';

class DeviceWrappedData {
  final DeviceCoreEvent? event;
  final dynamic data;
  
  DeviceWrappedData({
    this.event,
    required this.data,
  });

  @override
  String toString() => 'DeviceWrappedData(event: $event, data: $data)';

  String? getDeviceAddress() {
    return data['address'];
  }
}
