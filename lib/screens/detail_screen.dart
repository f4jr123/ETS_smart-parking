import 'package:flutter/material.dart';
import '../models/parking_sensor.dart';

class DetailScreen extends StatelessWidget {
  final ParkingSensor sensor;

  const DetailScreen({super.key, required this.sensor});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Perangkat'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Icon(Icons.device_hub, size: 80, color: Colors.blueGrey),
            const SizedBox(height: 20),
            Card(
              margin: EdgeInsets.zero,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    _buildDetailRow('Device ID', sensor.id.toString()),
                    const Divider(),
                    _buildDetailRow('Nama Alat', sensor.deviceName),
                    const Divider(),
                    _buildDetailRow('Status Saat Ini', sensor.status,
                        isHighlight: true,
                        color: sensor.status == 'Tersedia' ? Colors.green : Colors.red),
                    const Divider(),
                    _buildDetailRow('Kondisi Mesin', sensor.activeStatus),
                    const Divider(),
                    _buildDetailRow('Pembaruan Terakhir', sensor.lastUpdate),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, {bool isHighlight = false, Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.grey)),
          Text(
            value,
            style: TextStyle(
              fontWeight: isHighlight ? FontWeight.bold : FontWeight.normal,
              color: color ?? Colors.black87,
              fontSize: isHighlight ? 16 : 14,
            ),
          ),
        ],
      ),
    );
  }
}
