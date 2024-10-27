/// Make sure the event value matches the DeviceCoreEvent on Android/iOS native side
enum DeviceCoreEvent {
  // Connection
  onDeviceFound,
  onDeviceConnected,
  onDeviceDisconnected,

  // Data Response
  onDeviceInfoRsp,
  onTimeStampRsp,
  onErrorCodeRsp,
  onBatteryInfoRsp,

  // Streaming data
  onImuNotified,
  onMagNotified,
  onPressureNotified;

  static DeviceCoreEvent? from(String value) {
    switch (value) {
      // Connection
      case 'onDeviceFound':
        return DeviceCoreEvent.onDeviceFound;
      case 'onDeviceConnected':
        return DeviceCoreEvent.onDeviceConnected;
      case 'onDeviceDisconnected':
        return DeviceCoreEvent.onDeviceDisconnected;

      // Data Response
      case 'onDeviceInfoRsp':
        return DeviceCoreEvent.onDeviceInfoRsp;
      case 'onTimeStampRsp':
        return DeviceCoreEvent.onTimeStampRsp;
      case 'onErrorCodeRsp':
        return DeviceCoreEvent.onErrorCodeRsp;
      case 'onBatteryInfoRsp':
        return DeviceCoreEvent.onBatteryInfoRsp;

      // Streaming data
      case 'onImuNotified':
        return DeviceCoreEvent.onImuNotified;
      case 'onMagNotified':
        return DeviceCoreEvent.onMagNotified;
      case 'onPressureNotified':
        return DeviceCoreEvent.onPressureNotified;
      default:
        return null;
    }
  }
}
