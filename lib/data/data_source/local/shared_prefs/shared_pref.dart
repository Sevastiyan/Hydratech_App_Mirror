import 'package:shared_preferences/shared_preferences.dart';

class SharedPref {
  final _lastDataTime = '_lastDataTime';
  final _lastTimeSyncData = '_lastTimeSyncData';

  Future<void> setLastDatatime(DateTime time) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_lastDataTime, time.toIso8601String());
  }

  Future<DateTime?> getLastDatatime() async {
    final prefs = await SharedPreferences.getInstance();
    final time = prefs.getString(_lastDataTime);
    return time != null ? DateTime.parse(time) : null;
  }

  Future<void> setLastTimeSyncData(DateTime time) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_lastTimeSyncData, time.toIso8601String());
  }

  Future<DateTime?> getLastTimeSyncData() async {
    final prefs = await SharedPreferences.getInstance();
    final time = prefs.getString(_lastTimeSyncData);
    return time != null ? DateTime.parse(time) : null;
  }
}
