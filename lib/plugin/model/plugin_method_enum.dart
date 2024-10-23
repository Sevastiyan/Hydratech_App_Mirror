enum PluginMethodEnum {
  // PERMISSION
  isEnableBle('isEnableBle'),
  hasPermission('hasBlePermission'),

  // CONNECTION
  reconnectDevices('reconnectDevices'),
  startScan('startScan'),
  stopScan('stopScan'),
  connect('connect'),
  reConnect('reConnect'),
  disconnect('disconnect'),

  // DEVICE INFO DATA
  // getDeviceInfo('getDeviceInfo'),
  // setThermThreshold('setThermThreshold'),
  // setThermEpochTime('setThermEpochTime'),
  // setMeasurementInterval('setMeasurementInterval'),
  // getBatteryLevel('getBatteryLevel'),
  // getThermLog('getThermLog'),
  // getCurrentTemp('getCurrentTemp'),
  

  test('test');

  final String value;
  const PluginMethodEnum(this.value);
}
