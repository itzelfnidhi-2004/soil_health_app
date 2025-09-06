import 'dart:math';

class BluetoothService {
  final Random _random = Random();

  /// Simulates getting soil reading from Bluetooth device
  Future<Map<String, dynamic>> getSoilReading() async {
    await Future.delayed(const Duration(seconds: 2)); // simulate delay
    return {
      "temperature": 20 + _random.nextInt(15), // 20 - 35 °C
      "moisture": 40 + _random.nextInt(30), // 40% - 70%
      "timestamp": DateTime.now(),
    };
  }
}
