import 'dart:async';

import 'package:flex_sense/plugin/device_core/model/device_wrapped_data.dart';

class DeviceEventHandler {
  static final listeners = StreamController<DeviceWrappedData>.broadcast();

  static void handle({DeviceWrappedData? data}) async {
    if (data == null) {
      return;
    }
    listeners.add(data);
  }
}