import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/parking_sensor.dart';

class StorageService {
  static const String keyUsername = 'username';
  static const String keyThemeMode = 'theme_mode';
  static const String keyCachedSensors = 'cached_sensors';
  static const String keyLastRefreshSource = 'last_refresh_source';
  static const String keyLoginStatus = 'login_status';

  // Auth Operations
  static Future<void> saveLoginData(String username) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(keyUsername, username);
    await prefs.setBool(keyLoginStatus, true);
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(keyUsername);
    await prefs.setBool(keyLoginStatus, false);
    // clear cache on logout (optional, but let's do it)
    await prefs.remove(keyCachedSensors);
  }

  static Future<bool> getLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(keyLoginStatus) ?? false;
  }

  static Future<String?> getUsername() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(keyUsername);
  }

  // Theme Operations
  static Future<void> saveThemeMode(bool isDarkMode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(keyThemeMode, isDarkMode);
  }

  static Future<bool> getThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(keyThemeMode) ?? false; // default light mode
  }

  // Last Refresh Source
  static Future<void> saveLastRefreshSource(String source) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(keyLastRefreshSource, source);
  }

  static Future<String> getLastRefreshSource() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(keyLastRefreshSource) ?? 'None';
  }

  // Sensor Cache Operations
  static Future<void> cacheSensors(List<ParkingSensor> sensors) async {
    final prefs = await SharedPreferences.getInstance();
    List<Map<String, dynamic>> jsonList = sensors.map((s) => s.toJson()).toList();
    await prefs.setString(keyCachedSensors, jsonEncode(jsonList));
  }

  static Future<List<ParkingSensor>?> getCachedSensors() async {
    final prefs = await SharedPreferences.getInstance();
    String? jsonStr = prefs.getString(keyCachedSensors);
    if (jsonStr != null) {
      List<dynamic> parsedList = jsonDecode(jsonStr);
      return parsedList.map((json) => ParkingSensor.fromCacheJson(json)).toList();
    }
    return null;
  }
}
