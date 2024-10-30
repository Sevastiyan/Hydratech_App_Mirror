import 'package:flex_sense/plugin/device_core/models/found_device.dart';

enum ScreenState {
  none,
  checkPermission,
  checkBluetooth,
  checkLocation,
  scanning,
  deviceConnecting,
  deviceConnected,
  error,
}

enum DialogState {
  none,
  requireBluetoothPermission,
  requireLocationPermission,
  bluetoothNotAvailable,
  locationNotAvailable,
  pairingDevice,
  pairingFailed,
}

class ConnectDeviceScreenState {
  ScreenState screenState;
  DialogState dialogState;

  FoundDevice? connectingDevice;
  List<FoundDevice> foundDevices;

  ConnectDeviceScreenState({
    this.screenState = ScreenState.none,
    this.dialogState = DialogState.none,
    this.connectingDevice,
    required this.foundDevices,
  });

  ConnectDeviceScreenState copyWith({
    ScreenState? screenState,
    DialogState? dialogState,
    FoundDevice? connectingDevice,
    List<FoundDevice>? foundDevices,
  }) {
    return ConnectDeviceScreenState(
      screenState: screenState ?? this.screenState,
      dialogState: dialogState ?? this.dialogState,
      connectingDevice: connectingDevice ?? this.connectingDevice,
      foundDevices: foundDevices ?? this.foundDevices,
    );
  }
}
