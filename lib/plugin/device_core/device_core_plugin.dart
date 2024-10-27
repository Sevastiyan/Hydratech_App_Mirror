import 'dart:async';
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flex_sense/application/utils/logger.dart';
import 'package:flex_sense/plugin/channel_names.dart';
import 'package:flex_sense/plugin/device_core/handler/device_event_handler.dart';
import 'package:flex_sense/plugin/device_core/constant/device_core_event.dart';
import 'package:flex_sense/plugin/device_core/model/device_wrapped_data.dart';
import 'package:flex_sense/plugin/device_core/constant/device_core_method.dart';
import 'package:flutter/services.dart';
import 'package:permission_handler/permission_handler.dart';

class DeviceCorePlugin {
  static const _methodChannel = MethodChannel(ChannelNames.deviceCoreMethodChannel);

  static const _eventChannel = EventChannel(ChannelNames.deviceCoreEventChannel);

  static Stream<DeviceWrappedData> listenEvent() {
    return DeviceEventHandler.listeners.stream;
  }

  static StreamSubscription subscribeEvents() {
    return _eventChannel.receiveBroadcastStream().map((event) {
      try {
        return DeviceWrappedData(
            event: DeviceCoreEvent.from(event['event'] ?? ''), data: event['body']);
      } catch (error) {
        return null;
      }
    }).listen((event) {
      DeviceEventHandler.handle(data: event);
    });
  }

  static Future<bool> isEnableBle() async {
    try {
      final result = await _methodChannel.invokeMethod(DeviceCoreMethod.isBleEnabled.value);
      return Future.value(result);
    } catch (error) {
      return Future.value(false);
    }
  }

  static Future<bool> hasPermission() async {
    if (Platform.isAndroid) {
      DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();
      final androidInfo = await deviceInfoPlugin.androidInfo;
      final sdkVersion = androidInfo.version.sdkInt;
      if (sdkVersion >= 12) {
        final resultList = await Future.wait(
          [
            Permission.bluetooth.isGranted,
            Permission.bluetoothAdvertise.isGranted,
            Permission.bluetoothConnect.isGranted,
            Permission.bluetoothScan.isGranted,
            Permission.location.isGranted,
          ],
        );
        return !resultList.contains(false);
      }
      return await Permission.location.isGranted;
    } else {
      final result = await _methodChannel.invokeMethod(DeviceCoreMethod.hasBlePermission.value);
      return result as bool;
    }
  }

  static Future<bool> startScan() async {
    try {
      final result = await _methodChannel.invokeMethod(DeviceCoreMethod.startScan.value);
      return Future.value(result);
    } catch (error) {
      return Future.value(false);
    }
  }

  static Future<bool> stopScan() async {
    try {
      final result = await _methodChannel.invokeMethod(DeviceCoreMethod.stopScan.value);
      return Future.value(result);
    } catch (error) {
      return Future.value(false);
    }
  }

  static Future<bool> reConnect(String address) async {
    try {
      final result = await _methodChannel.invokeMethod(DeviceCoreMethod.reconnect.value, [address]);
      return Future.value(result);
    } catch (error) {
      return Future.value(false);
    }
  }

  static Future<bool> disconnect(String address) async {
    try {
      final result =
          await _methodChannel.invokeMethod(DeviceCoreMethod.disconnect.value, [address]);
      return Future.value(result);
    } catch (error) {
      Log.e(error);
      return Future.value(false);
    }
  }
}
