import 'package:intl/intl.dart';

class DateTimeUtils {}

extension DateTimeUtilsExtension on DateTime {
  String get toFileFormattedDate {
    final DateFormat formatter = DateFormat('MM-dd-yyyy-HH-mm-ss');
    return formatter.format(this);
  }

  bool isExpiredToken() {
    final time = subtract(const Duration(seconds: 10));
    return time.isBefore(DateTime.now());
  }
}
