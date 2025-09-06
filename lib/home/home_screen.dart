import 'package:flutter/material.dart';
import '../services/bluetooth_service.dart';
import '../services/firestore_service.dart';
import 'history_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final bluetoothService = BluetoothService();
  final firestoreService = FirestoreService();
  Map<String, dynamic>? latestReading;
  bool _loading = false;

  Future<void> _takeReading() async {
    setState(() => _loading = true);

    var reading = await bluetoothService.getSoilReading();
    await firestoreService.saveReading(reading);

    setState(() {
      latestReading = reading;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Soil Health App")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: _loading ? null : _takeReading,
              child: _loading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text("Test Soil"),
            ),
            const SizedBox(height: 20),
            if (latestReading != null) ...[
              Text("Latest Reading:",
                  style: Theme.of(context).textTheme.titleLarge),
              Text("🌡 Temp: ${latestReading!['temperature']} °C"),
              Text("💧 Moisture: ${latestReading!['moisture']} %"),
            ],
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const HistoryScreen()),
                );
              },
              child: const Text("View History"),
            ),
          ],
        ),
      ),
    );
  }
}


