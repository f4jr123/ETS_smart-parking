class ParkingSensor {
  final int id;
  final String deviceName;
  final String status; // "Tersedia" or "Terisi"
  final String activeStatus; // "Aktif"
  final String lastUpdate;

  ParkingSensor({
    required this.id,
    required this.deviceName,
    required this.status,
    required this.activeStatus,
    required this.lastUpdate,
  });

  factory ParkingSensor.fromJson(Map<String, dynamic> json) {
    // Mapping from JSONPlaceholder User format to IoT context
    int sensorId = json['id'];
    
    // Determine status fictitiously based on id (even = available, odd = occupied)
    String sensorStatus = (sensorId % 2 != 0) ? 'Tersedia' : 'Terisi';
    
    return ParkingSensor(
      id: sensorId,
      deviceName: 'Sensor ${json['name']}',
      status: sensorStatus,
      activeStatus: 'Aktif',
      lastUpdate: DateTime.now().toLocal().toString().split('.')[0], // roughly YYYY-MM-DD HH:MM:SS
    );
  }

  // To save/load from shared preferences cache
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'deviceName': deviceName,
      'status': status,
      'activeStatus': activeStatus,
      'lastUpdate': lastUpdate,
    };
  }

  factory ParkingSensor.fromCacheJson(Map<String, dynamic> json) {
    return ParkingSensor(
      id: json['id'],
      deviceName: json['deviceName'],
      status: json['status'],
      activeStatus: json['activeStatus'],
      lastUpdate: json['lastUpdate'],
    );
  }
}
