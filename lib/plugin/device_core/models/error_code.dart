// ignore_for_file: public_member_api_docs, sort_constructors_first
class ErrorCode {
  final int imuSensor;
  final int magSensor;
  final int batteryMonitor;

  ErrorCode({
    required this.imuSensor,
    required this.magSensor,
    required this.batteryMonitor,
  });

  static ErrorCode fromMap(dynamic map) {
    return ErrorCode(
      imuSensor: map['imuSensor'],
      magSensor: map['magSensor'],
      batteryMonitor: map['batteryMonitor'],
    );
  }
}
