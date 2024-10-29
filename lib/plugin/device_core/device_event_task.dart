import 'package:flex_sense/plugin/device_core/enum/event_enum.dart';

class DeviceEventTask {
  final EventEnum? event;
  final dynamic data;
  
  DeviceEventTask({
    this.event,
    required this.data,
  });

  @override
  String toString() => 'DeviceEventTask(event: $event, data: $data)';

  // String? getDeviceAddress() {
  //   return data['address'];
  // }
}
