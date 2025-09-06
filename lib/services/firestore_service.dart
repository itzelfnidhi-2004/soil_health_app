import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final CollectionReference readingsCollection =
      FirebaseFirestore.instance.collection("readings");

  /// Save soil reading to Firestore
  Future<void> saveReading(Map<String, dynamic> reading) async {
    await readingsCollection.add({
      "temperature": reading["temperature"],
      "moisture": reading["moisture"],
      "timestamp": Timestamp.fromDate(reading["timestamp"]),
    });
  }
}
