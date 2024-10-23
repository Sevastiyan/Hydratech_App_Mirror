enum DeviceCoreEvent {
  //CONNECTION
  onFoundDevice,
  onDeviceConnected,
  onDeviceDisconnected,

  //Streaming IMU data
  onImuUpdated;


  static DeviceCoreEvent? from(String value) {
    switch (value) {
      case 'onFoundDevice':
        return DeviceCoreEvent.onFoundDevice;
      case 'onDeviceConnected':
        return DeviceCoreEvent.onDeviceConnected;
      case 'onDeviceDisconnected':
        return DeviceCoreEvent.onDeviceDisconnected;

      //********************* Streaming ************************ */
      case 'onImuUpdated':
        return DeviceCoreEvent.onImuUpdated;
      default:
        return null;
    }
  }
}
