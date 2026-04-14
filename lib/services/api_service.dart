import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/parking_sensor.dart';

class ApiService {
  // We use users endpoint as our mock to get 10 devices
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com/users';

  Future<List<ParkingSensor>> fetchSensors() async {
    try {
      final response = await http.get(Uri.parse(_baseUrl)).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => ParkingSensor.fromJson(json)).toList();
      } else {
        throw Exception('Gagal memuat data dari server');
      }
    } catch (e) {
      throw Exception('Koneksi bermasalah atau timeout. Menggunakan data cache.');
    }
  }
}
