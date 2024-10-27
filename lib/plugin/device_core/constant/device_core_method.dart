/// Make sure the method value matches the DeviceCoreMethod on Android/iOS native side
enum DeviceCoreMethod {
  // Permission
  isBleEnabled('isBleEnabled'),
  hasBlePermission('hasBlePermission'),

  // Scanning
  startScan('startScan'),
  stopScan('stopScan'),

  // Connection
  connect('connect'),
  disconnect('disconnect'),
  reconnect('reconnect'),
  reconnectDevices('reconnectDevices'),

  // Device commands
  getDeviceInfo('getDeviceInfo'),
  setTimeStamp('setTimeStamp'),
  getTimeStamp('getTimeStamp'),
  getErrorCode('getErrorCode'),
  getBatteryInfo('getBatteryInfo');

  final String value;
  const DeviceCoreMethod(this.value);
}
