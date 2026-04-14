import 'package:flutter/material.dart';
import '../models/parking_sensor.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';

class SensorProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<ParkingSensor> _sensors = [];
  bool _isLoading = false;
  String _errorMessage = '';
  bool _isCachedData = false;

  List<ParkingSensor> get sensors => _sensors;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;
  bool get isCachedData => _isCachedData;

  int get availableSlots => _sensors.where((s) => s.status == 'Tersedia').length;
  int get occupiedSlots => _sensors.where((s) => s.status == 'Terisi').length;
  int get activeSensors => _sensors.length; // assuming all are active if fetched

  Future<void> fetchSensors() async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      _sensors = await _apiService.fetchSensors();
      _isCachedData = false;
      await StorageService.cacheSensors(_sensors);
      await StorageService.saveLastRefreshSource('Online API');
    } catch (e) {
      _errorMessage = e.toString();
      _isCachedData = true;
      // Load from cache
      List<ParkingSensor>? cached = await StorageService.getCachedSensors();
      if (cached != null && cached.isNotEmpty) {
        _sensors = cached;
        _errorMessage = 'Menggunakan data offline.';
        await StorageService.saveLastRefreshSource('Local Cache');
      } else {
        _sensors = [];
        _errorMessage = 'Gagal memuat data dan belum ada cache tersedia.';
      }
    }

    _isLoading = false;
    notifyListeners();
  }
}
